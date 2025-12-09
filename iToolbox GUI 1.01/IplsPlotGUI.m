function varargout = IplsPlotGUI(varargin)
% IPLSPLOTGUI M-file for IplsPlotGUI.fig
%      IPLSPLOTGUI, by itself, creates a new IPLSPLOTGUI or raises the existing
%      singleton*.
%
%      H = IPLSPLOTGUI returns the handle to a new IPLSPLOTGUI or the handle to
%      the existing singleton*.
%
%      IPLSPLOTGUI('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in IPLSPLOTGUI.M with the given input arguments.
%
%      IPLSPLOTGUI('Property','Value',...) creates a new IPLSPLOTGUI or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before IplsPlotGUI_OpeningFunction gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to IplsPlotGUI_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help IplsPlotGUI

% Last Modified by GUIDE v2.5 07-Apr-2006 11:43:05

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @IplsPlotGUI_OpeningFcn, ...
                   'gui_OutputFcn',  @IplsPlotGUI_OutputFcn, ...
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


% --- Executes just before IplsPlotGUI is made visible.
function IplsPlotGUI_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to IplsPlotGUI (see VARARGIN)

% Choose default command line output for IplsPlotGUI
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes IplsPlotGUI wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = IplsPlotGUI_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on selection change in ModelMatrix.
function ModelMatrix_Callback(hObject, eventdata, handles)
% hObject    handle to ModelMatrix (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = get(hObject,'String') returns ModelMatrix contents as cell array
%        contents{get(hObject,'Value')} returns selected item from ModelMatrix


% --- Executes during object creation, after setting all properties.
function ModelMatrix_CreateFcn(hObject, eventdata, handles)
% hObject    handle to ModelMatrix (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: listbox controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in LabelType.
function LabelType_Callback(hObject, eventdata, handles)
% hObject    handle to LabelType (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = get(hObject,'String') returns LabelType contents as cell array
%        contents{get(hObject,'Value')} returns selected item from LabelType


% --- Executes during object creation, after setting all properties.
function LabelType_CreateFcn(hObject, eventdata, handles)
% hObject    handle to LabelType (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in KindOfPlot.
function KindOfPlot_Callback(hObject, eventdata, handles)
% hObject    handle to KindOfPlot (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = get(hObject,'String') returns KindOfPlot contents as cell array
%        contents{get(hObject,'Value')} returns selected item from KindOfPlot


% --- Executes during object creation, after setting all properties.
function KindOfPlot_CreateFcn(hObject, eventdata, handles)
% hObject    handle to KindOfPlot (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
vars = evalin('base','who');
set(handles.ModelMatrix,'String',vars)

% --- Executes on button press in noNumOfPLS.
function noNumOfPLS_Callback(hObject, eventdata, handles)
% hObject    handle to noNumOfPLS (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of noNumOfPLS

if (get(handles.noNumOfPLS,'Value') == get(handles.noNumOfPLS,'min'))
    % then checkbox is not checked
    set(handles.NumberOfPLS,'Enable', 'off')
else
    set(handles.NumberOfPLS,'Enable', 'on')

end

function NumberOfPLS_Callback(hObject, eventdata, handles)
% hObject    handle to NumberOfPLS (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of NumberOfPLS as text
%        str2double(get(hObject,'String')) returns contents of NumberOfPLS as a double


% --- Executes during object creation, after setting all properties.
function NumberOfPLS_CreateFcn(hObject, eventdata, handles)
% hObject    handle to NumberOfPLS (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in IplsDOPLOT.
function IplsDOPLOT_Callback(hObject, eventdata, handles)

listModelMatrix = get(handles.ModelMatrix,'String');
indexModelMatrix = get(handles.ModelMatrix,'Value');
Model = evalin('base',listModelMatrix{indexModelMatrix(1)});

labeltype=int2str(get(handles.LabelType,'Value'));

switch labeltype
    case '1'
        labelty='intlabel'
    case '2'
        labelty='varlabel'
    case '3'
        labelty='wavlabel'
end

if (get(handles.MaxYaxisCheck,'Value') == get(handles.MaxYaxisCheck,'min'))
    max_yaxis=[];
else
    max_yaxis=str2double(get(handles.MaxYAxis,'String'));
end

if (get(handles.noNumOfPLS,'Value') == get(handles.noNumOfPLS,'min'))
    optimal_lvl_global=[];
else
    optimal_lvl_global=str2double(get(handles.NumberOfPLS,'String'));
end

if (get(handles.numberForPlot,'Value') == get(handles.numberForPlot,'min'))
    kindofplot=int2str(get(handles.KindOfPlot,'Value'));
    switch kindofplot
        case '1'
            kindplot='Cum'
        case '2'
            kindplot='Cum2'
    end
else
    kindplot=(get(handles.NumPlotType,'String'));
end

iplsplot(Model,labelty,optimal_lvl_global,max_yaxis,kindplot);

% hObject    handle to IplsDOPLOT (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)



function NumPlotType_Callback(hObject, eventdata, handles)
% hObject    handle to NumPlotType (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of NumPlotType as text
%        str2double(get(hObject,'String')) returns contents of NumPlotType as a double


% --- Executes during object creation, after setting all properties.
function NumPlotType_CreateFcn(hObject, eventdata, handles)
% hObject    handle to NumPlotType (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton3.
function pushbutton3_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on button press in numberForPlot.
function numberForPlot_Callback(hObject, eventdata, handles)
% hObject    handle to numberForPlot (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of numberForPlot
if (get(handles.numberForPlot,'Value') == get(handles.numberForPlot,'min'))
    % then checkbox is not checked
    set(handles.NumPlotType,'Enable', 'off')
else
    set(handles.NumPlotType,'Enable', 'on')

end


function MaxYAxis_Callback(hObject, eventdata, handles)
% hObject    handle to MaxYAxis (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of MaxYAxis as text
%        str2double(get(hObject,'String')) returns contents of MaxYAxis as a double


% --- Executes during object creation, after setting all properties.
function MaxYAxis_CreateFcn(hObject, eventdata, handles)
% hObject    handle to MaxYAxis (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in MaxYaxisCheck.
function MaxYaxisCheck_Callback(hObject, eventdata, handles)
% hObject    handle to MaxYaxisCheck (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of MaxYaxisCheck

if (get(handles.MaxYaxisCheck,'Value') == get(handles.MaxYaxisCheck,'min'))
    % then checkbox is not checked
    set(handles.MaxYAxis,'Enable', 'off')
else
    set(handles.MaxYAxis,'Enable', 'on')

end

function PLSRMSEIntervals_Callback(hObject, eventdata, handles)
% hObject    handle to PLSRMSEIntervals (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of PLSRMSEIntervals as text
%        str2double(get(hObject,'String')) returns contents of PLSRMSEIntervals as a double


% --- Executes during object creation, after setting all properties.
function PLSRMSEIntervals_CreateFcn(hObject, eventdata, handles)
% hObject    handle to PLSRMSEIntervals (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in checkPLSRMSE.
function checkPLSRMSE_Callback(hObject, eventdata, handles)
% hObject    handle to checkPLSRMSE (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkPLSRMSE

if (get(handles.checkPLSRMSE,'Value') == get(handles.checkPLSRMSE,'min'))
    % then checkbox is not checked
    set(handles.PLSRMSEIntervals,'Enable', 'off')
else
    set(handles.PLSRMSEIntervals,'Enable', 'on')

end


% --- Executes on button press in InfoIntervals.
function InfoIntervals_Callback(hObject, eventdata, handles)
% hObject    handle to InfoIntervals (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

list_ModelMatrix = get(handles.ModelMatrix,'String')
index_ModelMatrix = get(handles.ModelMatrix,'Value')
Model = evalin('base',list_ModelMatrix{index_ModelMatrix(1)})

intervals(Model)


% --- Executes on button press in PLMRMSE.
function PLMRMSE_Callback(hObject, eventdata, handles)
% hObject    handle to PLMRMSE (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

varsModel = get(handles.ModelMatrix,'String');
var_indexModel = get(handles.ModelMatrix,'Value');
ModelMatrix = evalin('base',varsModel{var_indexModel(1)});

figure
PLSRMSEint=str2double(get(handles.PLSRMSEIntervals,'String'));
if  (get(handles.checkPLSRMSE,'Value') == get(handles.checkPLSRMSE,'min'))
    % then checkbox is not checked
    plsrmse(ModelMatrix,0);
else
    plsrmse(ModelMatrix,PLSRMSEint);

end


% --- Executes on button press in pushbutton9.
function pushbutton9_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton9 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

PlsvsmGUI
