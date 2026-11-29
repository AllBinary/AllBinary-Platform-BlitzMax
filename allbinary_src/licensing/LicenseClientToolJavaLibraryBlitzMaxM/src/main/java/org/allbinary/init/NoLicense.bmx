' Generated Code Do Not Modify
' package org.allbinary.init
' juses Globals ClassLoader Exception

Type NoLicense Extends JObject
    

    Method jinit_NoLicense:NoLicense()
        Return Self
    End Method
End Type

Type NoLicense_S
    Global jinst:NoLicense_S

    Function jc:NoLicense_S()
        If jinst = Null Then
            jinst = New NoLicense_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function init(classLoader_l:ClassLoader, pathString:String)
        Globals_S.init(classLoader_l, pathString)
    End Function
End Type

