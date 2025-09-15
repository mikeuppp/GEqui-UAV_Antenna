function varargout = GEqui(varargin)
% GEQUI MATLAB code for GEqui.fig
%      GEQUI, by itself, creates a new GEQUI or raises the existing
%      singleton*.
%
%      H = GEQUI returns the handle to a new GEQUI or the handle to
%      the existing singleton*.
%
%      GEQUI('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GEQUI.M with the given input arguments.
%
%      GEQUI('Property','Value',...) creates a new GEQUI or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before GEqui_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to GEqui_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help GEqui

% Last Modified by GUIDE v2.5 04-Sep-2025 18:10:52

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @GEqui_OpeningFcn, ...
                   'gui_OutputFcn',  @GEqui_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before GEqui is made visible.
function GEqui_OpeningFcn(hObject, ~, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to GEqui (see VARARGIN)

% Choose default command line output for GEqui
handles.output = hObject;
imshow('aeroXess_Logo.jpg', 'Parent', handles.axes1);
% Update handles structure
guidata(hObject, handles);

% UIWAIT makes GEqui wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = GEqui_OutputFcn(hObject, ~, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;
guidata(hObject, handles);


% --- Executes on button press in defButton.
function defButton_Callback(hObject, ~, handles)
defaultdir = getappdata(0, 'LastDefineValue');
% defaultdir = [];
selectedFolder = uigetdir(defaultdir, 'Select a folder');
[upperDir, ~, ~] = fileparts(selectedFolder);
handles.defdir = selectedFolder;
setappdata(0, 'LastDefineValue', upperDir);
set(handles.dir0, 'String', selectedFolder);
guidata(hObject, handles);

function dir0_Callback(hObject, ~, handles)
guidata(hObject, handles);


% --- Executes during object creation, after setting all properties.
function dir0_CreateFcn(hObject, ~, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
guidata(hObject, handles);

% --- Executes on button press in iq1Button.
function iq1Button_Callback(hObject, ~, handles)
[file, location] = uigetfile('*.iq', 'Load .iq File', handles.defdir);
directory = strcat(location, file);
handles.iq1Dir = directory;
namestr = strsplit(file, '.');
handles.name1 = namestr{1};
set(handles.iq1Name, 'String', file);
guidata(hObject, handles);

function iq1Name_Callback(hObject, ~, handles)
guidata(hObject, handles);

% --- Executes during object creation, after setting all properties.
function iq1Name_CreateFcn(hObject, ~, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
guidata(hObject, handles);

% --- Executes on button press in xml1Button.
function xml1Button_Callback(hObject, ~, handles)
[file, location] = uigetfile('*.xml', 'Load .xml File', handles.defdir);
directory = strcat(location, file);
handles.xml1Dir = directory;
set(handles.xml1Name, 'String', file);
fid = fopen(directory, 'r');
y = textscan(fid, '%s', 'Delimiter','\n');
sample_num1 = str2double(y{1, 1}{3, 1}(10:end-10)); % Number of Samples
start_time1 = str2double(y{1, 1}{6, 1}(36:end-18)); % Sample Start Time
handles.startTime1 = start_time1; set(handles.iq1stime, 'String', sprintf('%12.6f', start_time1));
handles.sampleNum1 = sample_num1; set(handles.iq1Num, 'String', num2str(sample_num1));
guidata(hObject, handles);


function xml1Name_Callback(hObject, ~, handles)
guidata(hObject, handles);


% --- Executes during object creation, after setting all properties.
function xml1Name_CreateFcn(hObject, ~, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
guidata(hObject, handles);


% --- Executes on button press in iq2Button.
function iq2Button_Callback(hObject, ~, handles)
[file, location] = uigetfile('*.iq', 'Load .iq File', handles.defdir);
directory = strcat(location, file);
handles.iq2Dir = directory;
namestr = strsplit(file, '.');
handles.name2 = namestr{1};
set(handles.iq2Name, 'String', file);
guidata(hObject, handles);


function iq2Name_Callback(hObject, ~, handles)
guidata(hObject, handles);


% --- Executes during object creation, after setting all properties.
function iq2Name_CreateFcn(hObject, ~, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
guidata(hObject, handles);


% --- Executes on button press in xml2Button.
function xml2Button_Callback(hObject, ~, handles)
[file, location] = uigetfile('*.xml', 'Load .xml File', handles.defdir);
directory = strcat(location, file);
handles.xml2Dir = directory;
set(handles.xml2Name, 'String', file);
fid = fopen(directory, 'r');
y = textscan(fid, '%s', 'Delimiter','\n');
sample_num2 = str2double(y{1, 1}{3, 1}(10:end-10)); % Number of Samples
start_time2 = str2double(y{1, 1}{6, 1}(36:end-18)); % Sample Start Time
handles.startTime2 = start_time2; set(handles.iq2stime, 'String', sprintf('%12.6f', start_time2));
handles.sampleNum2 = sample_num2; set(handles.iq2Num, 'String', num2str(sample_num2));
if handles.startTime1 == handles.startTime2
    set(handles.iq1stime, 'BackgroundColor','green');
    set(handles.iq2stime, 'BackgroundColor','green');
else
    set(handles.iq1stime, 'BackgroundColor','red');
    set(handles.iq2stime, 'BackgroundColor','red');
end
if handles.sampleNum1 == handles.sampleNum2
    set(handles.iq1Num, 'BackgroundColor','green');
    set(handles.iq2Num, 'BackgroundColor','green');
else
    set(handles.iq1Num, 'BackgroundColor','red');
    set(handles.iq2Num, 'BackgroundColor','red');
end
guidata(hObject, handles);


function xml2Name_Callback(hObject, ~, handles)
guidata(hObject, handles);


% --- Executes during object creation, after setting all properties.
function xml2Name_CreateFcn(hObject, ~, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
guidata(hObject, handles);


% --- Executes on button press in process.
function process_Callback(hObject, ~, handles)
set(handles.status, 'String', 'Running...');
drawnow;

% --- Read IQ file 1 ---
[FID, ~] = fopen(handles.iq1Dir,'rb','s'); % the 's' specifies big endian for float formats
[data1, ~] = fread(FID, [2,inf], 'single', 'l');
fclose(FID);

% --- Read IQ file 2 ---
[FID, ~] = fopen(handles.iq2Dir,'rb','s'); % the 's' specifies big endian for float formats
[data2, ~] = fread(FID, [2,inf], 'single', 'l');
set(handles.status, 'String', 'Completed.');
fclose(FID);

% --- Find common length ---
L1 = size(data1, 2);
L2 = size(data2, 2);
L  = min(L1, L2);
handles.sampleNum = L;

% --- Trim both to same length ---
if handles.startTime1 == handles.startTime2
    if handles.sampleNum1 == L1 && handles.sampleNum2 == L2
        handles.data1_trim = data1(:, 1:L);
        handles.data2_trim = data2(:, 1:L);
    else
        errordlg('IQ and XML data are not matched. Please check.','Error');
    end
else
    errordlg('Start Times are different. Please select again.','Error');
end
guidata(hObject, handles);


% --- Executes on button press in saveDirButton.
function saveDirButton_Callback(hObject, ~, handles)
defaultdir = handles.defdir;
selectedFolder = uigetdir(defaultdir, 'Select a folder');
handles.saveDir = selectedFolder;
guidata(hObject, handles);

% --- Executes on button press in save.
function save_Callback(hObject, ~, handles)
set(handles.status1, 'String', 'Running...');
drawnow;
data1 = handles.data1_trim; data2 = handles.data2_trim;
currentTime = datetime('now');
currentTimeString = char(currentTime, 'yyyy-MM-dd_HH-mm');
% Saving IQ files
filename1 = strcat(currentTimeString, '_', handles.name1, '_CUT.iq');
iqFile1 = fullfile(handles.saveDir, filename1);
filename2 = strcat(currentTimeString, '_', handles.name2, '_CUT.iq');
iqFile2 = fullfile(handles.saveDir, filename2);

out1 = reshape(data1, 1, []);
out2 = reshape(data2, 1, []);

fid = fopen(iqFile1, 'wb', 's');
fwrite(fid, out1, 'single', 'l');
fclose(fid);

fid = fopen(iqFile2, 'wb', 's');
fwrite(fid, out2, 'single', 'l');
fclose(fid);

% Saving XML files
doc1 = xmlread(handles.xml1Dir);
doc1.getElementsByTagName('Samples').item(0).setTextContent(num2str(handles.sampleNum));
doc1.getElementsByTagName('DataFilename').item(0).setTextContent(filename1);
% doc1.getElementsByTagName('SampleStartTime').item(0).setTextContent('1749139999.12345');
filename11 = strcat(currentTimeString, '_', handles.name1, '_CUT.iq.xml'); 
xmlFile1 = fullfile(handles.saveDir, filename11);
xmlwrite(xmlFile1, doc1);

doc2 = xmlread(handles.xml2Dir);
doc2.getElementsByTagName('Samples').item(0).setTextContent(num2str(handles.sampleNum));
doc2.getElementsByTagName('DataFilename').item(0).setTextContent(filename2);
filename22 = strcat(currentTimeString, '_', handles.name2, '_CUT.iq.xml');
xmlFile2 = fullfile(handles.saveDir, filename22);
xmlwrite(xmlFile2, doc2);
try, system(['explorer /select,"' strrep(xmlFile2,'/','\') '"']); end
set(handles.status1, 'String', 'Completed.');
guidata(hObject, handles);


function iq1stime_Callback(hObject, ~, handles)
guidata(hObject, handles);


% --- Executes during object creation, after setting all properties.
function iq1stime_CreateFcn(hObject, ~, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
guidata(hObject, handles);


function iq1Num_Callback(hObject, ~, handles)
guidata(hObject, handles);


% --- Executes during object creation, after setting all properties.
function iq1Num_CreateFcn(hObject, ~, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
guidata(hObject, handles);


function iq2stime_Callback(hObject, ~, handles)
guidata(hObject, handles);


% --- Executes during object creation, after setting all properties.
function iq2stime_CreateFcn(hObject, ~, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
guidata(hObject, handles);


function iq2Num_Callback(hObject, ~, handles)
guidata(hObject, handles);


% --- Executes during object creation, after setting all properties.
function iq2Num_CreateFcn(hObject, ~, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
guidata(hObject, handles);
