# Udacity Self-Driving Car - Modal Application

This project contains a neural network model that can drive a car autonomously in the Udacity self-driving car simulator.

## 🚗 What's Included

- `drive.py` - Main application that communicates with the simulator
- `modal/modal.h5` - Pre-trained neural network model for steering prediction
- `modal_env/` - Python virtual environment with all dependencies
- `simulator-windows-64/` - Udacity self-driving car simulator
- Helper scripts for easy launching

## 🚀 Quick Start

### Method 1: Using the convenience scripts

1. **Start the Simulator:**
   ```
   Double-click: start_simulator.bat
   ```
   - Select your graphics settings
   - Choose **AUTONOMOUS** mode (important!)
   - The car will wait for connection

2. **Start the Modal Server:**
   ```
   Double-click: run_modal.bat
   ```
   - This will activate the Python environment and start the AI driver

### Method 2: Manual steps

1. **Start Simulator:**
   ```
   simulator-windows-64\Default Windows desktop 64-bit.exe
   ```

2. **Activate Environment and Run:**
   ```powershell
   modal_env\Scripts\Activate.ps1
   python drive.py
   ```

## 📊 How It Works

1. The simulator sends camera images to the Modal server on port 4567
2. The neural network processes each image and predicts steering angles
3. The server sends steering commands back to the simulator
4. The car drives autonomously based on these predictions

## 🔧 Technical Details

- **Communication:** Socket.IO over HTTP (port 4567)
- **Image Processing:** OpenCV for preprocessing (cropping, color conversion, blur, resize)
- **Model:** Keras/TensorFlow neural network trained on driving data
- **Input:** 200x66 YUV images
- **Output:** Steering angle (-1 to +1) and throttle (0 to 1)

## 🛠 Troubleshooting

**If the car doesn't move:**
- Make sure you selected AUTONOMOUS mode in the simulator
- Check that the Modal server shows "Connected" message
- Verify the simulator is running before starting drive.py

**If you get import errors:**
- Make sure the virtual environment is activated
- All dependencies are installed in modal_env/

**If the model won't load:**
- The model is loaded with compile=False for compatibility
- Make sure modal/modal.h5 exists

## 📋 Dependencies

- Python 3.x
- TensorFlow/Keras
- OpenCV
- NumPy
- Flask
- python-socketio
- eventlet
- matplotlib
- PIL (Pillow)

All dependencies are pre-installed in the modal_env virtual environment.

## 🎮 Simulator Controls

- **AUTONOMOUS:** AI drives the car
- **MANUAL:** You drive with keyboard/mouse
- **GRAPHICS:** Adjust quality for performance

Enjoy your autonomous driving experience! 🚗💨
