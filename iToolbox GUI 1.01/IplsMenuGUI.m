function varargout = IplsMenuGUI(varargin)
% IPLSMENUGUI M-file for IplsMenuGUI.fig
%      IPLSMENUGUI, by itself, creates a new IPLSMENUGUI or raises the existing
%      singleton*.
%
%      H = IPLSMENUGUI returns the handle to a new IPLSMENUGUI or the handle to
%      the existing singleton*.
%
%      IPLSMENUGUI('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in IPLSMENUGUI.M with the given input arguments.
%
%      IPLSMENUGUI('Property','Value',...) creates a new IPLSMENUGUI or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before IplsMenuGUI_OpeningFunction gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to IplsMenuGUI_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help IplsMenuGUI

% Last Modified by GUIDE v2.5 10-Apr-2006 10:23:52

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @IplsMenuGUI_OpeningFcn, ...
                   'gui_OutputFcn',  @IplsMenuGUI_OutputFcn, ...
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


% --- Executes just before IplsMenuGUI is made visible.
function IplsMenuGUI_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to IplsMenuGUI (see VARARGIN)

% Choose default command line output for IplsMenuGUI
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes IplsMenuGUI wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = IplsMenuGUI_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in IplsbuttonGUI.
function IplsbuttonGUI_Callback(hObject, eventdata, handles)
% hObject    handle to IplsbuttonGUI (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
IplsGUI2
% --- Executes on button press in BiplsGUI.
function BiplsGUI_Callback(hObject, eventdata, handles)
% hObject    handle to BiplsGUI (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
BiplsGUI

% --- Executes on button press in mwPLSGUI.
function mwPLSGUI_Callback(hObject, eventdata, handles)
% hObject    handle to mwPLSGUI (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
MwPLSGUI

% --- Executes on button press in plsmodelGUI.
function plsmodelGUI_Callback(hObject, eventdata, handles)
% hObject    handle to plsmodelGUI (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
plsmodelGUI

% --- Executes on button press in PLSpredictGUI.
function PLSpredictGUI_Callback(hObject, eventdata, handles)
% hObject    handle to PLSpredictGUI (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
PlsPredictGUI



% --- Executes on button press in SiplsGUI.
function SiplsGUI_Callback(hObject, eventdata, handles)
% hObject    handle to SiplsGUI (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
SiplsGUI

