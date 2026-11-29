' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses AbPathData StringValidationUtil FilePathData

Type FilePathUtil Extends JObject
    

    Method jinit_FilePathUtil:FilePathUtil()
        Return Self
    End Method
End Type

Type FilePathUtil_S
    Global jinst:FilePathUtil_S

    Function jc:FilePathUtil_S()
        If jinst = Null Then
            jinst = New FilePathUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function adjust:String(path:String)
        Local abPathData_l:AbPathData = AbPathData_S.getInstance()
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        Local filePathData_l:FilePathData = FilePathData_S.getInstance()
        If stringValidationUtil_l.isEmpty(path) Then
            Return filePathData_l.PATH_START
        End If
        path = (path).Replace(Chr(abPathData_l.SEPARATORCHAR), Chr(filePathData_l.SEPARATORCHAR))
        Return path
    End Function
End Type

