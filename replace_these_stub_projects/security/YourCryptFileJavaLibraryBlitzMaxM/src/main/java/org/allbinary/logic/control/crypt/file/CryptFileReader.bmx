' Generated Code Do Not Modify
' package org.allbinary.logic.control.crypt.file
' juses AbPath Exception InputStream

Type CryptFileReader Extends JObject
    

    Method jinit_CryptFileReader:CryptFileReader(decryptedExtension:String, encryptedExtension:String)
        Return Self
    End Method
    

    Method get:String(fileAbPath:AbPath)
        Return ""
    End Method
    

    Method getInputStream:InputStream(fileAbPath:AbPath)
        Return Null
    End Method
End Type

Type CryptFileReader_S
    Global jinst:CryptFileReader_S

    Function jc:CryptFileReader_S()
        If jinst = Null Then
            jinst = New CryptFileReader_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

