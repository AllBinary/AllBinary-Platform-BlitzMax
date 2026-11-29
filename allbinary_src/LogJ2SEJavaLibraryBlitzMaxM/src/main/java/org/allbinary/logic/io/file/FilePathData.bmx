' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses File

Type FilePathData Extends JObject
    Field SEPARATORCHAR:Int
    Field PATH_START:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FilePathData()
        Self.SEPARATORCHAR = File_S.jc().separatorChar
        Self.PATH_START = File_S.jc().separator
    End Method
    

    Method jinit_FilePathData:FilePathData()
        Self.jfields_FilePathData()
        If File_S.jc().separatorChar = 92 Then
            Self.PATH_START = File_S.jc().separator + File_S.jc().separator
        End If
        Return Self
    End Method
End Type

Type FilePathData_S
    Global jinst:FilePathData_S
    Field instance:FilePathData

    Function jc:FilePathData_S()
        If jinst = Null Then
            jinst = New FilePathData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FilePathData.jinit_FilePathData()
    End Method
    

    Function getInstance:FilePathData()
        Return FilePathData_S.jc().instance
    End Function
End Type

