function varargout = ItoolsGUI(varargin)
% ITOOLSGUI M-file for ItoolsGUI.fig
%      ITOOLSGUI, by itself, creates a new ITOOLSGUI or raises the existing
%      singleton*.
%
%      H = ITOOLSGUI returns the handle to a new ITOOLSGUI or the handle to
%      the existing singleton*.
%
%      ITOOLSGUI('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in ITOOLSGUI.M with the given input arguments.
%
%      ITOOLSGUI('Property','Value',...) creates a new ITOOLSGUI or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before ItoolsGUI_OpeningFunction gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to ItoolsGUI_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help ItoolsGUI

% Last Modified by GUIDE v2.5 30-Mar-2006 11:08:48

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @ItoolsGUI_OpeningFcn, ...
                   'gui_OutputFcn',  @ItoolsGUI_OutputFcn, ...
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


% --- Executes just before ItoolsGUI is made visible.
function ItoolsGUI_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to ItoolsGUI (see VARARGIN)

% Choose default command line output for ItoolsGUI
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes ItoolsGUI wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = ItoolsGUI_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in PLSMODELS.
function PLSMODELS_Callback(hObject, eventdata, handles)
% hObject    handle to PLSMODELS (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
IplsMenuGUI
% --- Executes on button press in PCAMODELS.
function PCAMODELS_Callback(hObject, eventdata, handles)
% hObject    handle to PCAMODELS (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
PCAMenuGUI

% --- Executes on button press in GeneticAlgoritms.
function GeneticAlgoritms_Callback(hObject, eventdata, handles)
% hObject    handle to GeneticAlgoritms (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
BiplsGUI

% --- Executes on button press in GenericTools.
function GenericTools_Callback(hObject, eventdata, handles)
% hObject    handle to GenericTools (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

PlotgenericGUI
