import os
import sys
import webview

def get_resource_path(relative_path):
    """Retorna o caminho correto tanto em desenvolvimento quanto empacotado no .exe (--onefile)."""
    if hasattr(sys, '_MEIPASS'):
        return os.path.join(sys._MEIPASS, relative_path)
    return os.path.join(os.path.abspath("."), relative_path)

def get_storage_dir():
    """Garante armazenamento persistente de localStorage e cookies na pasta AppData do Windows."""
    base_dir = os.environ.get('LOCALAPPDATA') or os.path.expanduser('~')
    storage_path = os.path.join(base_dir, 'gerador_de_rad_e_m_coronel_camilo_gomes_de_ara_jo_Dados')
    os.makedirs(storage_path, exist_ok=True)
    return storage_path

if __name__ == '__main__':
    html_file = get_resource_path('index.html')
    storage_folder = get_storage_dir()

    window = webview.create_window(
        title="RAD Fácil Pro • Gerador de Registro de Atividades Docentes",
        url=html_file,
        width=1280,
        height=800,
        resizable=True,
        maximized=True,
        frameless=False,
        fullscreen=False,
        text_select=True
    )

    # Inicia usando o motor moderno Microsoft Edge WebView2 com armazenamento persistente
    webview.start(
        private_mode=False,
        storage_path=storage_folder
    )
