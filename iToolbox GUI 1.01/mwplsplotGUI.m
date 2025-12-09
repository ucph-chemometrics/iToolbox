function varargout = mwplsplotGUI(varargin)
% MWPLSPLOTGUI M-file for mwplsplotGUI.fig
%      MWPLSPLOTGUI, by itself, creates a new MWPLSPLOTGUI or raises the existing
%      singleton*.
%
%      H = MWPLSPLOTGUI returns the handle to a new MWPLSPLOTGUI or the handle to
%      the existing singleton*.
%
%      MWPLSPLOTGUI('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in MWPLSPLOTGUI.M with the given input arguments.
%
%      MWPLSPLOTGUI('Property','Value',...) creates a new MWPLSPLOTGUI or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before mwplsplotGUI_OpeningFunction gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to mwplsplotGUI_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help mwplsplotGUI

% Last Modified by GUIDE v2.5 05-Apr-2006 15:52:25

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @mwplsplotGUI_OpeningFcn, ...
                   'gui_OutputFcn',  @mwplsplotGUI_OutputFcn, ...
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


% --- Executes just before mwplsplotGUI is made visible.
function mwplsplotGUI_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to mwplsplotGUI (see VARARGIN)

% Choose default command line output for mwplsplotGUI
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes mwplsplotGUI wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = mwplsplotGUI_OutputFcn(hObject, eventdata, handles) 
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


% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
vars = evalin('base','who');
set(handles.ModelMatrix,'String',vars)


% --- Executes on selection change in popupmenu1.
function popupmenu1_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = get(hObject,'String') returns popupmenu1 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu1


% --- Executes during object creation, after setting all properties.
function popupmenu1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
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


% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

listModelMatrix = get(handles.ModelMatrix,'String');
indexModelMatrix = get(handles.ModelMatrix,'Value');
mwModel = evalin('base',listModelMatrix{indexModelMatrix(1)});

labeltype=int2str(get(handles.LabelType,'Value'));

switch labeltype
    case '1'
        labelty='intlabel';
    case '2'
        labelty='varlabel';
   % case '3'
   %     labelty='wavlabel'
end


if (get(handles.noNumOfPLS,'Value') == get(handles.noNumOfPLS,'min'))
    optimal_lvl_global=[];
else
    optimal_lvl_global=str2double(get(handles.NumberOfPLS,'String'));
end

if (get(handles.MaxYaxisCheck,'Value') == get(handles.MaxYaxisCheck,'Max'))
    max_yaxis=str2double(get(handles.MaxYAxis,'String'));   
    mwplsplot(mwModel,labelty,optimal_lvl_global,max_yaxis)    
else
    mwplsplot(mwModel,labelty,optimal_lvl_global)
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


