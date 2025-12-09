function varargout = PLStablesGUI(varargin)
% PLSTABLESGUI M-file for PLStablesGUI.fig
%      PLSTABLESGUI, by itself, creates a new PLSTABLESGUI or raises the existing
%      singleton*.
%
%      H = PLSTABLESGUI returns the handle to a new PLSTABLESGUI or the handle to
%      the existing singleton*.
%
%      PLSTABLESGUI('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in PLSTABLESGUI.M with the given input arguments.
%
%      PLSTABLESGUI('Property','Value',...) creates a new PLSTABLESGUI or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before PLStablesGUI_OpeningFunction gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to PLStablesGUI_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help PLStablesGUI

% Last Modified by GUIDE v2.5 04-Apr-2006 10:25:00

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @PLStablesGUI_OpeningFcn, ...
                   'gui_OutputFcn',  @PLStablesGUI_OutputFcn, ...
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


% --- Executes just before PLStablesGUI is made visible.
function PLStablesGUI_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to PLStablesGUI (see VARARGIN)

% Choose default command line output for PLStablesGUI
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes PLStablesGUI wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = PLStablesGUI_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in IplsPlotGUI.
function IplsPlotGUI_Callback(hObject, eventdata, handles)
% hObject    handle to IplsPlotGUI (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
IPCAGUI


% --- Executes on button press in MWPLSplot.
function MWPLSplot_Callback(hObject, eventdata, handles)
% hObject    handle to MWPLSplot (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
NipalsGUI








