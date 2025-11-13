function varargout = ProjekROINTAN(varargin)
% ProjekROINTAN MATLAB code for ProjekROINTAN.fig
%      ProjekROINTAN, by itself, creates a new ProjekROINTAN or raises the existing
%      singleton*.
%
%      H = ProjekROINTAN returns the handle to a new ProjekROINTAN or the handle to
%      the existing singleton*.
%
%      ProjekROINTAN('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in ProjekROINTAN.M with the given input arguments.
%
%      ProjekROINTAN('Property','Value',...) creates a new ProjekROINTAN or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before ProjekROINTAN_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to ProjekROINTAN_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help ProjekROINTAN

% Last Modified by GUIDE v2.5 12-Nov-2025 17:37:10

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @ProjekROINTAN_OpeningFcn, ...
                   'gui_OutputFcn',  @ProjekROINTAN_OutputFcn, ...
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

end
% --- Executes just before ProjekROINTAN is made visible.
function ProjekROINTAN_OpeningFcn(hObject, eventdata, handles, varargin)
    % Choose default command line output for ProjekROINTAN
    handles.output = hObject;

    % Update handles structure
    guidata(hObject, handles);
end

% --- Outputs from this function are returned to the command line.
function varargout = ProjekROINTAN_OutputFcn(hObject, eventdata, handles)
    varargout{1} = handles.output;
end


function editAlCount_Callback(hObject, eventdata, handles)
% hObject    handle to editAlCount (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of editAlCount as text
%        str2double(get(hObject,'String')) returns contents of editAlCount as a double

end
% --- Executes during object creation, after setting all properties.
function editAlCount_CreateFcn(hObject, eventdata, handles)
% hObject    handle to editAlCount (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

end

function editStateCount_Callback(hObject, eventdata, handles)
% hObject    handle to editStateCount (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of editStateCount as text
%        str2double(get(hObject,'String')) returns contents of editStateCount as a double

end
% --- Executes during object creation, after setting all properties.
function editStateCount_CreateFcn(hObject, eventdata, handles)
% hObject    handle to editStateCount (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
end

% --- Executes on button press in btnGenerate.
function btnGenerate_Callback(hObject, eventdata, handles)
% hObject    handle to btnGenerate (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
nAlt = round(str2double(get(handles.editAlCount,'String')));
nState = round(str2double(get(handles.editStateCount,'String')));
if isnan(nAlt) || nAlt < 1, nAlt = 1; end
if isnan(nState) || nState < 1, nState = 1; end
nAlt = min(nAlt,5);
nState = min(nState,5);

% prepare column and row names
colNames = arrayfun(@(j) sprintf('S%d',j), 1:nState, 'UniformOutput', false);
rowNames = arrayfun(@(i) sprintf('A%d',i), 1:nAlt, 'UniformOutput', false);

% set table Data to zeros of size nAlt x nState
data = zeros(nAlt, nState);
set(handles.tablePayoff,'Data',data);
set(handles.tablePayoff,'ColumnName',colNames);
set(handles.tablePayoff,'RowName',rowNames);
% store counts in handles
handles.nAlt = nAlt;
handles.nState = nState;
guidata(hObject, handles);

% update hasil label area
set(handles.hasil,'String','Tabel dibuat.');
%notifikasi
msgbox('Tabel dibuat!');

end
% --- Executes on selection change in popupMethod.
function popupMethod_Callback(hObject, eventdata, handles)
% hObject    handle to popupMethod (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupMethod contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupMethod
end

% --- Executes during object creation, after setting all properties.
function popupMethod_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupMethod (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
end


function txtResult_Callback(hObject, eventdata, handles)
% hObject    handle to txtResult (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtResult as text
%        str2double(get(hObject,'String')) returns contents of txtResult as a double

end
% --- Executes during object creation, after setting all properties.
function txtResult_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtResult (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
end

% --- Executes on slider movement.
function sliderAlpha_Callback(hObject, eventdata, handles)
% hObject    handle to sliderAlpha (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'Value') returns position of slider
%        get(hObject,'Min') and get(hObject,'Max') to determine range of slider

alphaVal = get(hObject,'Value');
if isfield(handles,'alpha')
    set(handles.alpha,'String',sprintf('\\alpha (Optimisme): %.2f', alphaVal));
end
% store if perlu
handles.alphaVal = alphaVal;
guidata(hObject, handles);
end

% --- Executes during object creation, after setting all properties.
function sliderAlpha_CreateFcn(hObject, eventdata, handles)
% hObject    handle to sliderAlpha (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: slider controls usually have a light gray background.
if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end
end

% --- Executes on button press in btnHitung.
function btnHitung_Callback(hObject, eventdata, handles)
    % --- PAKSA COMMIT EDIT YANG BELUM TERSIMPAN DI UITABLE ---
    % Kadang pengguna mengetik lalu langsung klik Hitung -> edit belum committed.
    % Pindahkan fokus sementara ke uicontrol lain dan paksa GUI update.
    drawnow; pause(0.01);
    try
        % Pindahkan fokus ke tombol lain (pilih tombol yang memang ada di GUI-mu)
        if isfield(handles, 'btnIsiTabel')
            uicontrol(handles.btnIsiTabel);
        elseif isfield(handles, 'pushGenerate')
            uicontrol(handles.pushGenerate);
        elseif isfield(handles, 'figure1')
            figure(handles.figure1);
        else
            drawnow;
        end
    catch
        drawnow;
    end
    drawnow; pause(0.01);

    % --- Ambil data dari tabel payoff (setelah commit) ---
    rawData = get(handles.tablePayoff, 'Data');

    % --- Validasi keberadaan data ---
    if isempty(rawData)
        errordlg('Tabel payoff masih kosong. Tekan "Generate Table" dan isi datanya.', 'Error');
        return;
    end

    % --- Normalisasi bentuk data ---
    % Jika sudah numeric matrix, gunakan langsung
    if isnumeric(rawData)
        data = rawData;
    elseif iscell(rawData)
        % Konversi setiap sel dengan aman:
        %  - jika numeric -> pakai langsung
        %  - jika string -> str2double
        %  - jika kosong -> NaN (akan kita tangani)
        data = nan(size(rawData));
        for i = 1:numel(rawData)
            v = rawData{i};
            if isnumeric(v) && ~isempty(v)
                data(i) = v;
            elseif isstring(v) || ischar(v)
                s = strtrim(string(v));
                if isempty(s)
                    data(i) = NaN;
                else
                    num = str2double(s);
                    if isempty(num) || isnan(num)
                        data(i) = NaN;
                    else
                        data(i) = num;
                    end
                end
            else
                data(i) = NaN;
            end
        end
    else
        % jika bentuk lain (rare), coba konversi via string
        try
            data = str2double(string(rawData));
        catch
            errordlg('Format data tabel tidak dikenali.', 'Error');
            return;
        end
    end

    % --- Jika seluruh tabel masih NaN -> berarti belum diisi sama sekali ---
    if all(isnan(data(:)))
        errordlg('Isi semua nilai pada tabel payoff sebelum menghitung.', 'Error');
        return;
    end

    % --- Ganti NaN (sel kosong) dengan 0 agar perhitungan tetap berjalan ---
    % jika kamu ingin paksa wajib isi semua, ganti bagian ini dengan return/errordlg
    data(isnan(data)) = 0;

    [m, n] = size(data);

    % --- Ambil nama alternatif & keadaan dari handles (hasil Generate) jika ada ---
    if isfield(handles, 'namaAlternatif') && isfield(handles, 'namaKeadaan')
        namaAlternatif = handles.namaAlternatif;
        namaKeadaan = handles.namaKeadaan;
    else
        % fallback: ambil dari edit box atau buat A1..An / S1..Sn
        if isfield(handles, 'editAlternatif')
            s = strtrim(get(handles.editAlternatif, 'String'));
            if ~isempty(s)
                namaAlternatif = strtrim(strsplit(s, ','));
            else
                namaAlternatif = arrayfun(@(x) ['A' num2str(x)], 1:m, 'UniformOutput', false);
            end
        else
            namaAlternatif = arrayfun(@(x) ['A' num2str(x)], 1:m, 'UniformOutput', false);
        end
        if isfield(handles, 'editKeadaan')
            s2 = strtrim(get(handles.editKeadaan, 'String'));
            if ~isempty(s2)
                namaKeadaan = strtrim(strsplit(s2, ','));
            else
                namaKeadaan = arrayfun(@(x) ['S' num2str(x)], 1:n, 'UniformOutput', false);
            end
        else
            namaKeadaan = arrayfun(@(x) ['S' num2str(x)], 1:n, 'UniformOutput', false);
        end
    end

    % Pastikan ukuran nama sesuai ukuran data
    if numel(namaAlternatif) ~= m
        namaAlternatif = arrayfun(@(x) ['A' num2str(x)], 1:m, 'UniformOutput', false);
    end
    if numel(namaKeadaan) ~= n
        namaKeadaan = arrayfun(@(x) ['S' num2str(x)], 1:n, 'UniformOutput', false);
    end

    % --- Ambil metode ---
    methods = get(handles.popupMethod, 'String');
    idx = get(handles.popupMethod, 'Value');
    method = strtrim(lower(methods{idx}));

    % --- Ambil alpha ---
    if isfield(handles, 'editAlpha')
        alpha = str2double(get(handles.editAlpha, 'String'));
        if isnan(alpha) || alpha < 0 || alpha > 1
            alpha = 0.6;
        end
    else
        alpha = 0.6;
    end

    % --- Hitung berdasarkan metode ---
    switch method
        case 'maximax'
            max_per_baris = max(data, [], 2);
            nilai = max(max_per_baris);
            alternatif = find(max_per_baris == nilai);

        case {'maximin', 'wald'}
            min_per_baris = min(data, [], 2);
            nilai = max(min_per_baris);
            alternatif = find(min_per_baris == nilai);

        case 'laplace'
            rata_per_baris = mean(data, 2);
            nilai = max(rata_per_baris);
            alternatif = find(rata_per_baris == nilai);

        case 'hurwicz (alpha 0.6)'
            max_per_baris = max(data, [], 2);
            min_per_baris = min(data, [], 2);
            nilai_hurwicz = alpha .* max_per_baris + (1 - alpha) .* min_per_baris;
            nilai = max(nilai_hurwicz);
            alternatif = find(nilai_hurwicz == nilai);

        case 'savage'
            terbaik_per_kolom = max(data, [], 1);
            regret = repmat(terbaik_per_kolom, size(data,1), 1) - data;
            max_regret = max(regret, [], 2);
            nilai = min(max_regret);
            alternatif = find(max_regret == nilai);

        otherwise
            errordlg('Metode tidak dikenali', 'Error');
            return;
    end

    % --- Siapkan string hasil ---
    if isempty(alternatif)
        hasil = 'Tidak ditemukan alternatif terbaik (cek input).';
    else
        if numel(alternatif) > 1
            hasilAlt = strjoin(namaAlternatif(alternatif), ', ');
        else
            hasilAlt = namaAlternatif{alternatif};
        end
        switch method
            case 'maximax'
                hasil = sprintf('Jadi, Hasil dari perhitungan pada Metode Maximax adalah Baris %s ( dengan nilai %.2f)', hasilAlt, nilai);
            case {'maximin', 'wald'}
                hasil = sprintf('Jadi, Hasil dari perhitungan pada Metode Maximin adalah Baris %s (dengan nilai %.2f)', hasilAlt, nilai);
            case 'laplace'
                hasil = sprintf('Jadi, Hasil dari perhitungan pada Metode Laplace adalah Baris %s ( dengan nilai %.2f)', hasilAlt, nilai);
            case 'hurwicz (alpha 0.6)'
                hasil = sprintf('Jadi, Hasil dari perhitungan pada Metode Hurwicz (Alpha=%.2f ) adalah Baris %s (dengan nilai %.2f)', alpha, hasilAlt, nilai);
            case 'savage'
                hasil = sprintf('Jadi, Hasil dari perhitungan pada Metode Savage adalah Baris %s (dengan nilai %.2f)', hasilAlt, nilai);
        end
    end

    % --- Tampilkan hasil ---
    if isfield(handles, 'hasil')
        set(handles.hasil, 'String', hasil);
    else
        msgbox(hasil, 'Hasil');
    end

    % --- Gambar grafik ---
    cla(handles.axesGrafik, 'reset');
    axes(handles.axesGrafik);
    switch method
        case 'maximax'
            bar(max_per_baris);
            title('Metode Maximax');
        case {'maximin','wald'}
            bar(min_per_baris);
            title('Metode Maximin');
        case 'laplace'
            bar(rata_per_baris);
            title('Metode Laplace');
        case 'hurwicz (alpha 0.6)'
            bar(nilai_hurwicz);
            title(sprintf('Metode Hurwicz (Alpha=%.2f)', alpha));
        case 'savage'
            bar(max_regret);
            title('Metode Savage (Minimax Regret)');
    end
    set(gca, 'XTickLabel', namaAlternatif);
    xlabel('Baris'); ylabel('Kolom');
    grid on;
end



function editRow_Callback(hObject, eventdata, handles)
% hObject    handle to editRow (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of editRow as text
%        str2double(get(hObject,'String')) returns contents of editRow as a double
end

% --- Executes during object creation, after setting all properties.
function editRow_CreateFcn(hObject, eventdata, handles)
% hObject    handle to editRow (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

end

function editValue_Callback(hObject, eventdata, handles)
% hObject    handle to editValue (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of editValue as text
%        str2double(get(hObject,'String')) returns contents of editValue as a double

end
% --- Executes during object creation, after setting all properties.
function editValue_CreateFcn(hObject, eventdata, handles)
% hObject    handle to editValue (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

end

function editCol_Callback(hObject, eventdata, handles)
% hObject    handle to editCol (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of editCol as text
%        str2double(get(hObject,'String')) returns contents of editCol as a double
end

% --- Executes during object creation, after setting all properties.
function editCol_CreateFcn(hObject, eventdata, handles)
% hObject    handle to editCol (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
end

% --- Executes on button press in pushbutton5.
function pushbutton5_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
 % Ambil data dari tabel
    data = get(handles.tablePayoff, 'Data');
    
    % Ambil input dari EditText
    row = str2double(get(handles.editRow, 'String'));
    col = str2double(get(handles.editCol, 'String'));
    val = str2double(get(handles.editValue, 'String'));
    
    % Validasi numeric
    if isnan(row) || isnan(col) || isnan(val)
        errordlg('Input baris, kolom, dan nilai harus berupa angka!','Input Error');
        return;
    end
    
    % Validasi batas baris/kolom
    [maxRow, maxCol] = size(data);
    if row < 1 || row > maxRow || col < 1 || col > maxCol
        errordlg('Nomor baris/kolom melebihi ukuran tabel!','Index Error');
        return;
    end
    
    % Isi nilai ke cell yang dipilih
    data(row, col) = val;
    
    % Simpan balik ke tabel GUI
    set(handles.tablePayoff, 'Data', data);
    
    % Kosongkan input setelah update
    set(handles.editValue, 'String', '');
end



function editAlternatif_Callback(hObject, eventdata, handles)
% hObject    handle to editAlternatif (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of editAlternatif as text
%        str2double(get(hObject,'String')) returns contents of editAlternatif as a double

end
% --- Executes during object creation, after setting all properties.
function editAlternatif_CreateFcn(hObject, eventdata, handles)
% hObject    handle to editAlternatif (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

end

function editKeadaan_Callback(hObject, eventdata, handles)
% hObject    handle to editKeadaan (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of editKeadaan as text
%        str2double(get(hObject,'String')) returns contents of editKeadaan as a double
end

% --- Executes during object creation, after setting all properties.
function editKeadaan_CreateFcn(hObject, eventdata, handles)
% hObject    handle to editKeadaan (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
end


% --- Executes on button press in pushGenerate.
function pushGenerate_Callback(hObject, eventdata, handles)
    % --- Ambil input nama alternatif & keadaan ekonomi ---
    alternatifStr = strtrim(get(handles.editAlternatif, 'String'));
    keadaanStr = strtrim(get(handles.editKeadaan, 'String'));

    % --- Validasi input kosong ---
    if isempty(alternatifStr) || isempty(keadaanStr)
        errordlg('Masukkan baris dan kolom (pisahkan dengan koma).', 'Input Error');
        return;
    end

    % --- Pisahkan berdasarkan koma & hapus spasi ---
    namaAlternatif = strtrim(strsplit(alternatifStr, ','));
    namaKeadaan = strtrim(strsplit(keadaanStr, ','));

    % --- Hitung jumlah baris dan kolom ---
    nAlternatif = numel(namaAlternatif);
    nKeadaan = numel(namaKeadaan);

    % --- Validasi jumlah ---
    if nAlternatif == 0 || nKeadaan == 0
        errordlg('baris atau kolom tidak valid.', 'Input Error');
        return;
    end

    % --- Buat tabel kosong ---
    dataKosong = cell(nAlternatif, nKeadaan);

    % --- Tampilkan tabel ke GUI ---
    set(handles.tablePayoff, ...
        'Data', dataKosong, ...
        'RowName', namaAlternatif, ...
        'ColumnName', namaKeadaan, ...
        'ColumnEditable', true(1, nKeadaan));  % kolom bisa diisi langsung

    % --- Simpan ke struktur handles ---
    handles.namaAlternatif = namaAlternatif;
    handles.namaKeadaan = namaKeadaan;
    guidata(hObject, handles);

    % --- Beri notifikasi ---
    msgbox('nama baris dan nama kolom terisi!, isi tabel pay off.', 'Sukses');
end


function editNilai_Callback(hObject, eventdata, handles)
% hObject    handle to editNilai (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of editNilai as text
%        str2double(get(hObject,'String')) returns contents of editNilai as a double
end

% --- Executes during object creation, after setting all properties.
function editNilai_CreateFcn(hObject, eventdata, handles)
% hObject    handle to editNilai (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
end

% --- Executes on button press in btnIsiTabel.
function btnIsiTabel_Callback(hObject, eventdata, handles)
    % --- Ambil input nilai tabel ---
    strNilai = strtrim(get(handles.editNilai, 'String'));
    
    % --- Validasi input kosong ---
    if isempty(strNilai)
        errordlg('Masukkan nilai tabel dipisahkan dengan koma (,) untuk kolom dan titik koma (;) untuk baris.', 'Input Kosong');
        return;
    end

    % --- Pisahkan per baris (tanda ;) ---
    baris = strsplit(strNilai, ';');
    data = [];

    % --- Loop setiap baris untuk memproses kolom ---
    for i = 1:length(baris)
        nilaiStr = strsplit(strtrim(baris{i}), ',');
        nilaiNum = str2double(strtrim(nilaiStr));

        % Jika ada elemen yang bukan angka
        if any(isnan(nilaiNum))
            errordlg(sprintf('Baris %d mengandung nilai non-numerik atau kosong.', i), 'Input Error');
            return;
        end

        data = [data; nilaiNum];
    end

    % --- Cek ukuran tabel yang sudah dibuat ---
    tableData = get(handles.tablePayoff, 'Data');
    [m, n] = size(tableData);
    [m2, n2] = size(data);

    % --- Jika ukuran tidak cocok ---
    if m2 ~= m || n2 ~= n
        choice = questdlg(sprintf(['Ukuran input (%dx%d) tidak sama dengan tabel saat ini (%dx%d).\n' ...
                                   'Apakah ingin mengganti ukuran tabel?'], m2, n2, m, n), ...
                                   'Konfirmasi Ukuran Tabel', ...
                                   'Ya', 'Tidak', 'Tidak');
        if strcmp(choice, 'Ya')
            % Ganti ukuran tabel dan nama jika perlu
            set(handles.tablePayoff, 'Data', num2cell(data));

            % Update row dan column names agar tetap sinkron
            handles.namaAlternatif = arrayfun(@(x) sprintf('A%d', x), 1:m2, 'UniformOutput', false);
            handles.namaKeadaan = arrayfun(@(x) sprintf('S%d', x), 1:n2, 'UniformOutput', false);
            set(handles.tablePayoff, 'RowName', handles.namaAlternatif, 'ColumnName', handles.namaKeadaan);
        else
            return;
        end
    else
        % --- Jika ukuran cocok, langsung isi tabel ---
        set(handles.tablePayoff, 'Data', num2cell(data));
    end

    % --- Simpan data baru ke handles ---
    guidata(hObject, handles);

    msgbox('Nilai payoff berhasil dimasukkan ke tabel!', 'Sukses');
end


% --- Executes on button press in pushbutton11.
function pushbutton11_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton11 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
choice = questdlg('Apakah Anda yakin ingin keluar dari aplikasi?', ...
                  'Konfirmasi Keluar', ...
                  'Ya', 'Tidak', 'Tidak');
switch choice
    case 'Ya'
        % Tutup GUI
        close(gcf);
    case 'Tidak'
        % Tidak melakukan apa-apa
        return;
end
end


% --- Executes on button press in btnhapus.
function btnhapus_Callback(hObject, eventdata, handles)
    % --- Konfirmasi sebelum reset ---
    choice = questdlg('Apakah Anda yakin ingin menghapus semua data dan mengosongkan tabel?', ...
                      'Konfirmasi', ...
                      'Ya', 'Tidak', 'Tidak');
    if strcmp(choice, 'Ya')
        % --- Kosongkan semua edit text ---
        if isfield(handles, 'editAlCount')
            set(handles.editAlCount, 'String', '');
        end
        if isfield(handles, 'editStateCount')
            set(handles.editStateCount, 'String', '');
        end
        if isfield(handles, 'editAlternatif')
            set(handles.editAlternatif, 'String', '');
        end
        if isfield(handles, 'editKeadaan')
            set(handles.editKeadaan, 'String', '');
        end
        if isfield(handles, 'editNilai')
            set(handles.editNilai, 'String', '');
        end
        if isfield(handles, 'editAlpha')
            set(handles.editAlpha, 'String', '');
        end

        % --- Kosongkan tabel payoff ---
        if isfield(handles, 'tablePayoff')
            set(handles.tablePayoff, 'Data', {}, 'RowName', {}, 'ColumnName', {});
        end

        % --- Kosongkan hasil perhitungan ---
        if isfield(handles, 'hasil')
            set(handles.hasil, 'String', '');
        end

        % --- Hapus grafik (jika ada) ---
        if isfield(handles, 'axesGrafik')
            cla(handles.axesGrafik, 'reset');
            title(handles.axesGrafik, '');
        end

        % --- Hapus variabel di handles (opsional) ---
        handles.namaAlternatif = {};
        handles.namaKeadaan = {};
        guidata(hObject, handles);

        % --- Notifikasi ---
        msgbox('Semua input dan tabel telah dihapus.');
    end
end
