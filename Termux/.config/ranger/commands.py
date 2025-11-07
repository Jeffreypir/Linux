# This is a sample commands.py.  You can add your own commands here.
#
# Please refer to commands_full.py for all the default commands and a complete
# documentation.  Do NOT add them all here, or you may end up with defunct
# commands when upgrading ranger.

# A simple command for demonstration purposes follows.
# -----------------------------------------------------------------------------

from __future__ import (absolute_import, division, print_function)

# You can import any python module as needed.
import os

# You always need to import ranger.api.commands here to get the Command class:
from ranger.api.commands import Command


# Any class that is a subclass of "Command" will be integrated into ranger as a
# command.  Try typing ":my_edit<ENTER>" in ranger!
class my_edit(Command):
    # The so-called doc-string of the class will be visible in the built-in
    # help that is accessible by typing "?c" inside ranger.
    """:my_edit <filename>

    A sample command for demonstration purposes that opens a file in an editor.
    """

    # The execute method is called when you run this command in ranger.
    def execute(self):
        # self.arg(1) is the first (space-separated) argument to the function.
        # This way you can write ":my_edit somefilename<ENTER>".
        if self.arg(1):
            # self.rest(1) contains self.arg(1) and everything that follows
            target_filename = self.rest(1)
        else:
            # self.fm is a ranger.core.filemanager.FileManager object and gives
            # you access to internals of ranger.
            # self.fm.thisfile is a ranger.container.file.File object and is a
            # reference to the currently selected file.
            target_filename = self.fm.thisfile.path

        # This is a generic function to print text in ranger.
        self.fm.notify("Let's edit the file " + target_filename + "!")

        # Using bad=True in fm.notify allows you to print error messages:
        if not os.path.exists(target_filename):
            self.fm.notify("The given file does not exist!", bad=True)
            return

        # This executes a function from ranger.core.acitons, a module with a
        # variety of subroutines that can help you construct commands.
        # Check out the source, or run "pydoc ranger.core.actions" for a list.
        self.fm.edit_file(target_filename)

    # The tab method is called when you press tab, and should return a list of
    # suggestions that the user will tab through.
    # tabnum is 1 for <TAB> and -1 for <S-TAB> by default
    def tab(self, tabnum):
        # This is a generic tab-completion function that iterates through the
        # content of the current directory.
        return self._tab_directory_content()


# Criar arquivos com neovim 

class touch_nvim(Command):
    """
    :touch_nvim <filename>

    Cria um novo arquivo com o nome especificado e abre no Neovim.
    """

    def execute(self):
        from os.path import join

        if not self.arg(1):
            self.fm.notify("Você precisa fornecer um nome para o arquivo.", bad=True)
            return

        filename = join(self.fm.thisdir.path, self.rest(1))
        if not os.path.exists(filename):
            open(filename, 'a').close()

        self.fm.edit_file(filename, app='nvim')


# Listagem de discos 

import subprocess
import tempfile

class list_disks(Command):
    def execute(self):
        # Comando para listar /dev/sdX com tipo de FS
        cmd = ["lsblk", "-o", "NAME,MOUNTPOINT,FSTYPE", "-p", "-n"]
        result = subprocess.run(cmd, capture_output=True, text=True)

        # Filtra apenas /dev/sdX*
        lines = [line for line in result.stdout.splitlines() if line.startswith("/dev/sd")]

        if not lines:
            self.fm.notify("Nenhum dispositivo /dev/sd* encontrado.", bad=True)
            return

        # Cria arquivo temporário
        with tempfile.NamedTemporaryFile("w", delete=False, prefix="disks_", suffix=".txt") as f:
            f.write("\n".join(lines))
            temp_path = f.name

        # Abre o arquivo no ranger
        self.fm.select_file(temp_path)



class mount_disk(Command):
    def execute(self):
        part = self.arg(1)
        dev = f"/dev/{part}"

        # Detectar tipo de filesystem
        fs_type = subprocess.getoutput(f"lsblk -no FSTYPE {dev}").strip().lower()

        # Escolher ponto de montagem baseado no tipo
        if fs_type == "ntfs":
            mount_point = os.path.expanduser("~/ssd-driver")
            options = " -t ntfs "
        elif fs_type in ("vfat", "fat"):
            mount_point = os.path.expanduser("~/usb-driver")
            options = "-o umask=000"
        else:
            mount_point = os.path.expanduser("~/pendriver")
            options = ""

        # Criar diretório se necessário
        if not os.path.exists(mount_point):
            os.makedirs(mount_point)

        # Montar com ou sem opções
        cmd = f"sudo mount {options} {dev} {mount_point}".strip()
        self.fm.run(cmd)

class umount_disk(Command):
    def execute(self):
        part = self.arg(1)
        dev = f"/dev/{part}"
        cmd = f"sudo umount {dev}"
        self.fm.run(cmd)

