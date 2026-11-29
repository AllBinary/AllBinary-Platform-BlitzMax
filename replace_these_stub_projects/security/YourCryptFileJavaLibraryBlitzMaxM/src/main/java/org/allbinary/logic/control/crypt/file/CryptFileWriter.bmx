' Generated Code Do Not Modify
' package org.allbinary.logic.control.crypt.file
' juses AbPath Document Exception

Type CryptFileWriter Extends JObject
    

    Method jinit_CryptFileWriter:CryptFileWriter(decryptedExtension:String, encryptedExtension:String)
        Return Self
    End Method
    

    Method write(fileAbPath:AbPath, document_l:Document)
    End Method
End Type

Type CryptFileWriter_S
    Global jinst:CryptFileWriter_S

    Function jc:CryptFileWriter_S()
        If jinst = Null Then
            jinst = New CryptFileWriter_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

