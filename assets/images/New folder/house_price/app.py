from flask import Flask, render_template, request, jsonify
import pandas as pd
import numpy as np
import pickle
import os
from sklearn.model_selection import train_test_split
from sklearn.linear_model import LinearRegression
from sklearn.metrics import mean_squared_error, r2_score
from sklearn.preprocessing import StandardScaler

app = Flask(__name__)

# Function to train the model
def train_model():
    # Check if data directory exists, if not create it
    if not os.path.exists('data'):
        os.makedirs('data')
    
    # Check if model directory exists, if not create it
    if not os.path.exists('model'):
        os.makedirs('model')
    
    # Check if dataset exists, if not generate it
    if not os.path.exists('data/house_prices.csv'):
        exec(open('dataset_generator.py').read())
    
    # Load the dataset
    data = pd.read_csv('data/house_prices.csv')
    
    # Split features and target
    X = data.drop('price', axis=1)
    y = data['price']
    
    # Split the data into training and testing sets
    X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)
    
    # Standardize the features
    scaler = StandardScaler()
    X_train_scaled = scaler.fit_transform(X_train)
    X_test_scaled = scaler.transform(X_test)
    
    # Create and train the model
    model = LinearRegression()
    model.fit(X_train_scaled, y_train)
    
    # Evaluate the model
    y_pred = model.predict(X_test_scaled)
    mse = mean_squared_error(y_test, y_pred)
    r2 = r2_score(y_test, y_pred)
    
    print(f"Model trained with MSE: {mse:.2f} and R² score: {r2:.2f}")
    
    # Save the model and scaler
    with open('model/model.pkl', 'wb') as f:
        pickle.dump(model, f)
    
    with open('model/scaler.pkl', 'wb') as f:
        pickle.dump(scaler, f)
    
    return model, scaler, mse, r2

# Load or train the model
if not (os.path.exists('model/model.pkl') and os.path.exists('model/scaler.pkl')):
    model, scaler, mse, r2 = train_model()
else:
    # Load the model and scaler
    with open('model/model.pkl', 'rb') as f:
        model = pickle.load(f)
    
    with open('model/scaler.pkl', 'rb') as f:
        scaler = pickle.load(f)

@app.route('/')
def home():
    # Load dataset statistics for display
    if os.path.exists('data/house_prices.csv'):
        data = pd.read_csv('data/house_prices.csv')
        stats = {
            'count': len(data),
            'avg_price': f"${data['price'].mean():,.2f}",
            'min_price': f"${data['price'].min():,.2f}",
            'max_price': f"${data['price'].max():,.2f}",
            'avg_area': f"{data['area'].mean():.0f} sq ft",
            'avg_bedrooms': f"{data['bedrooms'].mean():.1f}",
            'avg_bathrooms': f"{data['bathrooms'].mean():.1f}"
        }
    else:
        stats = {}
    
    return render_template('index.html', stats=stats)

@app.route('/predict', methods=['POST'])
def predict():
    try:
        # Get input data from the form
        area = float(request.form['area'])
        bedrooms = int(request.form['bedrooms'])
        bathrooms = int(request.form['bathrooms'])
        age = int(request.form['age'])
        garage = int(request.form['garage'])
        yard_size = float(request.form['yard_size'])
        distance_to_city = float(request.form['distance_to_city'])
        
        # Create a dataframe with the input
        input_data = pd.DataFrame({
            'area': [area],
            'bedrooms': [bedrooms],
            'bathrooms': [bathrooms],
            'age': [age],
            'garage': [garage],
            'yard_size': [yard_size],
            'distance_to_city': [distance_to_city]
        })
        
        # Scale the input data
        input_scaled = scaler.transform(input_data)
        
        # Make prediction
        prediction = model.predict(input_scaled)[0]
        
        # Format the prediction as currency
        formatted_prediction = f"${prediction:,.2f}"
        
        return render_template('index.html', prediction=formatted_prediction)
    
    except Exception as e:
        return render_template('index.html', error=str(e))

@app.route('/retrain', methods=['GET'])
def retrain():
    try:
        model, scaler, mse, r2 = train_model()
        return jsonify({'success': True, 'mse': mse, 'r2': r2})
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)})

if __name__ == '__main__':
    app.run(debug=True)
