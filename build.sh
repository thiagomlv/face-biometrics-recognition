ROOT_DIR=$(pwd)

mkdir -p build bin external resources/models

# Download models
cd "$ROOT_DIR/models"

wget http://dlib.net/files/dlib_face_recognition_resnet_model_v1.dat.bz2
bzip2 -d dlib_face_recognition_resnet_model_v1.dat.bz2
rm -rf dlib_face_recognition_resnet_model_v1.dat.bz

wget http://dlib.net/files/shape_predictor_5_face_landmarks.dat.bz2
bzip2 -d shape_predictor_5_face_landmarks.dat.bz2
rm -rf shape_predictor_5_face_landmarks.dat.bz2