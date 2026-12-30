"C:\Program Files\Microsoft Visual Studio\2022\Professional\MSBuild\Current\Bin\MSBuild.exe" ^
	"C:\My Projects\IoTBridgeMqtt\Build\Build.csproj" ^
	-t:BuildSetup ^
	-p:Configuration=Release

if errorlevel 1 goto Error

"C:\My Projects\IoTGateway\Utilities\Waher.Utility.Install\bin\Release\PublishOutput\win-x86\Waher.Utility.Install.exe" ^
	-dk IoTBridgeMqtt.Dockerfile ^
	-de IoTBridgeMqtt.env ^
	-d "/var/lib/IoT Gateway" ^
	-a "/var/lib/IoT Gateway" ^
	-s "/opt/IoTGateway/ConsoleBridge" ^
	-m ConsoleBridge\bin\Release\PublishOutputLinux\linux-x64\ConsoleBridge.manifest

docker desktop start
if errorlevel 1 goto Error

docker build -f IoTBridgeMqtt.Dockerfile -t iot-bridge-mqtt:latest .
if errorlevel 1 goto Error

docker login tagroot.io

docker tag iot-bridge-mqtt:latest tagroot.io/iot-bridge-mqtt:latest
docker push tagroot.io/iot-bridge-mqtt:latest
if errorlevel 1 goto Error

goto Done

:Error

:Done

echo 
