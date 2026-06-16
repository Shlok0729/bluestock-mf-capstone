import os

print("Starting Bluestock pipeline...")

os.system("python scripts/data_cleaning.py")
os.system("python scripts/recommender.py")

print("Pipeline completed successfully")