%% 0. Prepare

% A. Turn OFF the OAIBox gNB. It should *NOT* be transmitting. Otherwise,
% everything will eat shit.

%% 1. Open a connection to the Pi-Radio hardware and perform self-calibration
ip = "192.168.137.43";	% IP Address
isDebug = false;		% print debug messages
sdr1 = piradio.sdr.FullyDigital('ip', ip, 'isDebug', isDebug, 'figNum', 200, 'name', 'navy-001', 'fc', 3.56988e9);
sdr1.fpga.configure('../../config/rfsoc_n48.cfg');

sdr1.disable_realtime;
sdr1.calRxArray
sdr1.calTxArray

% So far, the hardware has been in non-real-time mode. Everything takes
% place through MATLAB (generating a TX waveform, transmitting it,
% receiving the waveform, applying beamforming, etc). At the end of this
% block executing, we have a fully-calibrated piece of hardware. 

%% 2. Enable real time operation
sdr1.calc_w(0, -25); % Form a beam at 0, null at -25 degrees
sdr1.configure_realtime(1);

%% 3. Turn on the gNB and the UE. It should Connect