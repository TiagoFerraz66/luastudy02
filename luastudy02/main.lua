-- Project: Metal Plate Weight & Cost Calculator
-- Goal: Calculate the mass of a steel/aluminum plate and its price

print("=======================================")
print("     METAL PLATE CALCULATOR (SI)       ")
print("=======================================")

-- 1. Constants (Densities in kg/m³)
local density_steel = 7850
local density_aluminum = 2700

-- 2. User Inputs (Dimensions in mm)
print("Enter plate Length (mm):")
local length = io.read("*n") / 1000 -- Converting to meters

print("Enter plate Width (mm):")
local width = io.read("*n") / 1000  -- Converting to meters

print("Enter plate Thickness (mm):")
local thick = io.read("*n") / 1000  -- Converting to meters

print("Enter Price per kg (USD/BRL):")
local price_per_kg = io.read("*n")

-- 3. Calculations
local volume = length * width * thick
local mass_steel = volume * density_steel
local mass_alum = volume * density_aluminum

-- 4. Results
print("\n--- RESULTS ---")
print(string.format("Volume: %.6f m³", volume))
print("---------------------------------------")
print(string.format("STEEL Plate Weight: %.2f kg", mass_steel))
print(string.format("STEEL Total Price:  $ %.2f", mass_steel * price_per_kg))
print("---------------------------------------")
print(string.format("ALUMINUM Plate Weight: %.2f kg", mass_alum))
print(string.format("ALUMINUM Total Price:  $ %.2f", mass_alum * price_per_kg))
print("=======================================")
