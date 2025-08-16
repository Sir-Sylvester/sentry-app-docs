import { serve } from 'https://deno.land/std@0.168.0/http/server.ts'
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

const corsHeaders = {
    'Access-Control-Allow-Origin': '*',
    'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
}

interface VerificationRequest {
    userId: string
    ghanaCardId: string
    ghanaCardFrontUrl: string
    ghanaCardBackUrl: string
    selfiePhotoUrl: string
}

serve(async (req) => {
    // Handle CORS preflight requests
    if (req.method === 'OPTIONS') {
        return new Response('ok', { headers: corsHeaders })
    }

    try {
        // Create Supabase client
        const supabaseClient = createClient(
            Deno.env.get('SUPABASE_URL') ?? '',
            Deno.env.get('SUPABASE_ANON_KEY') ?? '',
            {
                global: {
                    headers: { Authorization: req.headers.get('Authorization')! },
                },
            }
        )

        // Get the user from the auth token
        const {
            data: { user },
            error: userError,
        } = await supabaseClient.auth.getUser()

        if (userError || !user) {
            return new Response(
                JSON.stringify({ error: 'Unauthorized' }),
                { status: 401, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
            )
        }

        // Parse request body
        const { userId, ghanaCardId, ghanaCardFrontUrl, ghanaCardBackUrl, selfiePhotoUrl }: VerificationRequest = await req.json()

        // Validate required fields
        if (!userId || !ghanaCardId || !ghanaCardFrontUrl || !ghanaCardBackUrl || !selfiePhotoUrl) {
            return new Response(
                JSON.stringify({ error: 'Missing required fields' }),
                { status: 400, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
            )
        }

        // Verify that the user ID matches the authenticated user
        if (userId !== user.id) {
            return new Response(
                JSON.stringify({ error: 'User ID mismatch' }),
                { status: 403, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
            )
        }

        // Start a transaction to ensure data consistency
        const { data: existingUser, error: existingUserError } = await supabaseClient
            .from('users')
            .select('id, verification_status')
            .eq('ghana_card_id', ghanaCardId)
            .maybeSingle()

        if (existingUserError) {
            return new Response(
                JSON.stringify({ error: 'Error checking existing user' }),
                { status: 500, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
            )
        }

        if (existingUser) {
            return new Response(
                JSON.stringify({ error: 'Ghana Card already registered' }),
                { status: 400, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
            )
        }

        // Verify Ghana Card (mock implementation)
        const isGhanaCardValid = await verifyGhanaCard(ghanaCardId)
        if (!isGhanaCardValid) {
            return new Response(
                JSON.stringify({ error: 'Invalid Ghana Card number' }),
                { status: 400, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
            )
        }

        // Verify selfie matches Ghana Card photo (mock implementation)
        const isSelfieValid = await verifySelfie(ghanaCardFrontUrl, selfiePhotoUrl)
        if (!isSelfieValid) {
            return new Response(
                JSON.stringify({ error: 'Selfie does not match Ghana Card photo' }),
                { status: 400, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
            )
        }

        // Update user verification status
        const { data: updatedUser, error: updateError } = await supabaseClient
            .from('users')
            .update({
                ghana_card_id: ghanaCardId,
                ghana_card_front_url: ghanaCardFrontUrl,
                ghana_card_back_url: ghanaCardBackUrl,
                selfie_photo_url: selfiePhotoUrl,
                verification_status: 'verified', // Set to verified since we've done the checks
                is_verified: true,
                verified_at: new Date().toISOString(),
            })
            .eq('id', userId)
            .select()
            .single()

        if (updateError) {
            return new Response(
                JSON.stringify({ error: 'Error updating user verification' }),
                { status: 500, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
            )
        }

        return new Response(
            JSON.stringify({
                message: 'Verification completed successfully',
                user: updatedUser,
            }),
            { status: 200, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
        )
    } catch (error) {
        return new Response(
            JSON.stringify({ error: 'Internal server error' }),
            { status: 500, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
        )
    }
})

// Mock verification functions - replace with actual implementations
async function verifyGhanaCard(ghanaCardId: string): Promise<boolean> {
    // TODO: Implement actual Ghana Card verification
    // This could involve calling an external API
    return true
}

async function verifySelfie(ghanaCardPhotoUrl: string, selfiePhotoUrl: string): Promise<boolean> {
    // TODO: Implement actual face matching
    // This could involve using an AI service
    return true
} 