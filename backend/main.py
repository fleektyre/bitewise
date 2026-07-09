from fastapi import FastAPI, Request
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
import uvicorn
import time

app = FastAPI(title="Bitewise AI Backend")

# Add CORS middleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"], # In production, replace with specific origins
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# We expect a JSON payload containing the 34 parameters
class OnboardingData(BaseModel):
    responses: dict

@app.post("/generate-plan")
async def generate_plan(data: OnboardingData):
    print("Received Onboarding Data:", data.responses)
    
    # Simulate AI Generation Delay (loading screen will display while this happens)
    time.sleep(3)
    
    # Deeply Mocked JSON representing an AI-generated African Meal Plan
    # In a real app, we would inject data.responses into a Gemini or GPT-4 prompt here.
    
    mock_plan = {
        "user_profile": {
            "status": "Targeting Weight Loss" if data.responses.get('primary_goal') == 'Lose weight' else "Targeting Health",
            "location": data.responses.get('location_name', 'Global'),
            "daily_calories": 2100,
            "macros": {
                "protein": "140g",
                "carbs": "200g",
                "fats": "65g"
            }
        },
        "daily_schedule": [
            {
                "time": "08:00 AM",
                "meal": "Breakfast",
                "title": "Protein Oat-Swallow with Groundnut",
                "description": "A mix of rolled oats blended to a swallow consistency served with a light peanut soup.",
                "calories": 450
            },
            {
                "time": "01:30 PM",
                "meal": "Lunch",
                "title": "Grilled Chicken & Jollof Quinoa",
                "description": "African spiced grilled chicken breast served with a healthy spin on Jollof using Quinoa.",
                "calories": 600
            },
            {
                "time": "04:00 PM",
                "meal": "Snack",
                "title": "Roasted Plantain (Boli) & Nuts",
                "description": "A slice of Boli with a handful of cashew nuts for healthy fats.",
                "calories": 250
            },
            {
                "time": "07:30 PM",
                "meal": "Dinner",
                "title": "Seafood Okra Soup (No Swallow)",
                "description": "Light, highly nutritious Okra soup packed with prawns, fish, and rich in fiber.",
                "calories": 400
            }
        ],
        "hydration_goal": "2.5 Liters / Day"
    }

    return {"status": "success", "plan": mock_plan}

if __name__ == "__main__":
    # Run the server on port 8000
    uvicorn.run("main:app", host="0.0.0.0", port=8000, reload=True)
