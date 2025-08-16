// Setup type definitions for built-in Supabase Runtime APIs
import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from 'jsr:@supabase/supabase-js@2'

// Ghana Card ID validation
const GHANA_CARD_REGEX = /^GHA-\d{9}-[A-Z]$/

// Service number validation
const SERVICE_NUMBER_REGEX = /^\d{5}$/

// Verify police credentials
async function verifyPoliceCredentials(supabase: any, serviceNumber: string, ghanaCardId: string): Promise<boolean> {
    // Validate service number format
    if (!SERVICE_NUMBER_REGEX.test(serviceNumber)) {
        return false
    }

    // Validate Ghana Card format
    if (!GHANA_CARD_REGEX.test(ghanaCardId)) {
        return false
    }

    // Check if service number and Ghana Card match in the database
    const { data: policeCredential, error } = await supabase
        .from('police_credentials')
        .select('ghana_card')
        .eq('service_number', serviceNumber)
        .maybeSingle()

    if (error) {
        throw error
    }

    return policeCredential?.ghana_card === ghanaCardId
}

// Verify Ghana Card
function verifyGhanaCard(ghanaCardId: string, frontImageUrl: string, backImageUrl: string): boolean {
    // Validate Ghana Card format
    if (!GHANA_CARD_REGEX.test(ghanaCardId)) {
        return false
    }

    // Check if image URLs are provided
    if (!frontImageUrl || !backImageUrl) {
        return false
    }

    // Mock image validation - in reality, this would use an external API
    // For now, we just check if the URLs are present
    return true
}

Deno.serve(async (req) => {
    try {
        const { serviceNumber, ghanaCardId, frontImageUrl, backImageUrl, verificationType } = await req.json()

        // Create Supabase client
        const supabase = createClient(
            Deno.env.get('FUNC_SUPABASE_URL') ?? '',
            Deno.env.get('FUNC_SUPABASE_ANON_KEY') ?? '',
            { global: { headers: { Authorization: req.headers.get('Authorization')! } } }
        )

        // Check if Ghana Card is already registered
        const { data: existingUser, error: userError } = await supabase
            .from('users')
            .select('ghana_card')
            .eq('ghana_card', ghanaCardId)
            .maybeSingle()

        if (userError) {
            throw userError
        }

        if (existingUser) {
            return new Response(
                JSON.stringify({ error: 'Ghana Card already registered' }),
                {
                    headers: { 'Content-Type': 'application/json' },
                    status: 400
                }
            )
        }

        let isValid = false

        if (verificationType === 'police') {
            isValid = await verifyPoliceCredentials(supabase, serviceNumber, ghanaCardId)
        } else {
            isValid = verifyGhanaCard(ghanaCardId, frontImageUrl, backImageUrl)
        }

        return new Response(
            JSON.stringify({ isValid }),
            {
                headers: { 'Content-Type': 'application/json' },
                status: 200
            }
        )
    } catch (err) {
        return new Response(
            JSON.stringify({ message: err?.message ?? err }),
            {
                headers: { 'Content-Type': 'application/json' },
                status: 500
            }
        )
    }
}) 