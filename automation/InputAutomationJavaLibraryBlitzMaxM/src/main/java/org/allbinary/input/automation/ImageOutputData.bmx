' Generated Code Do Not Modify
' package org.allbinary.input.automation
' juses StringMaker JSystem FilePathData

Type ImageOutputData Extends JObject
    

    Method jinit_ImageOutputData:ImageOutputData()
        Return Self
    End Method
End Type

Type ImageOutputData_S
    Global jinst:ImageOutputData_S
    Field SAVE_PATH:String

    Function jc:ImageOutputData_S()
        If jinst = Null Then
            jinst = New ImageOutputData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SAVE_PATH = New StringMaker.jinit_StringMaker().append(JSystem_S.getProperty("user.dir")).appendchar(FilePathData_S.getInstance().SEPARATORCHAR).append("saves").appendchar(FilePathData_S.getInstance().SEPARATORCHAR).toString()
    End Method
End Type

