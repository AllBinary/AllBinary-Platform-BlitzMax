' Generated Code Do Not Modify
' package org.allbinary.logic.io.path
' juses AbPathData FilePathData AbFilePath AbPath Exception StringValidationUtil StringUtil

Type PathUtil Extends JObject
    Field abPathData_PathUtil_t:AbPathData
    Field filePathData_PathUtil_t:FilePathData

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PathUtil()
        Self.abPathData_PathUtil_t = AbPathData_S.getInstance()
        Self.filePathData_PathUtil_t = FilePathData_S.getInstance()
    End Method
    

    Method jinit_PathUtil:PathUtil()
        Self.jfields_PathUtil()
        Return Self
    End Method
    

    Method getExtensionWithAbFilePath:String(abFilePath_l:AbFilePath)
        Return Self.abPathData_PathUtil_t.getExtension(abFilePath_l.toString())
    End Method
    

    Method getExtensionWithAbPath:String(abPath_l:AbPath)
        Return Self.abPathData_PathUtil_t.getExtension(abPath_l.toString())
    End Method
    

    Method getWithoutExtensionWithAbFilePath:String(abFilePath_l:AbFilePath)
        Return Self.getWithoutExtension(abFilePath_l.toString())
    End Method
    

    Method getWithoutExtensionWithAbPath:String(abPath_l:AbPath)
        Return Self.getWithoutExtension(abPath_l.toString())
    End Method
    

    Method getWithoutExtension:String(filePath:String)
        Local indexOfFileExtensionDelmiter:Int = Self.abPathData_PathUtil_t.getExtensionIndex(filePath)
        Local pathWithoutExtension:String = filePath
        If indexOfFileExtensionDelmiter >= 0 Then
            pathWithoutExtension = (filePath)[0..indexOfFileExtensionDelmiter]
        End If
        Return pathWithoutExtension
    End Method
    

    Method isValid:Int(path:String)
        If Self.isValidStart(path) Then
            If Self.isValidEnd(path) Then
                Return True
            End If
        End If
        Return False
    End Method
    

    Method isValidStart:Int(path:String)
        If ((path)[0] = Self.abPathData_PathUtil_t.SEPARATORCHAR) Or ((path)[0] = Asc(".")) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isValidEnd:Int(path:String)
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        If stringValidationUtil_l.isEmpty(path) Then
            Return False
        End If
        If (path)[(path).Length - 1] = Self.abPathData_PathUtil_t.SEPARATORCHAR Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method adjustStart:String(path:String)
        If (Not Self.isValidStart(path)) Then
            path = Self.abPathData_PathUtil_t.SEPARATOR + path
        End If
        Return path
    End Method
    

    Method adjustEnd:String(path:String)
        If (Not Self.isValidEnd(path)) Then
            path = path + Self.abPathData_PathUtil_t.SEPARATOR
        End If
        Return path
    End Method
    

    Method adjust:String(path:String)
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        If stringValidationUtil_l.isEmpty(path) Then
            Return Self.abPathData_PathUtil_t.SEPARATOR
        End If
        If JR.indexOf(path, "\") >= 0 Then
            path = (path).Replace(Chr(92), Chr(Self.abPathData_PathUtil_t.SEPARATORCHAR))
        End If
        Return path
    End Method
    

    Method removeNameFromPath:AbPath(path:String)
        Local endIndex:Int = JR.lastIndexOf(path, Self.abPathData_PathUtil_t.SEPARATOR)
        If endIndex < 0 Then
            endIndex = JR.lastIndexOf(path, Chr(Self.filePathData_PathUtil_t.SEPARATORCHAR))
        End If
        If endIndex < 0 Then
            Return AbPath_S.createAbPath()
        End If
        If (path).Length = (endIndex + 1) Then
            Return Self.removeNameFromPath((path)[0..endIndex - 1])
        Else
            Local pathWithoutName:String = (path)[0..endIndex]
            Return New AbPath.jinit_AbPath(pathWithoutName, StringUtil_S.getInstance().EMPTY_STRING)
        End If
        Return Null
    End Method
End Type

Type PathUtil_S
    Global jinst:PathUtil_S
    Field instance:PathUtil

    Function jc:PathUtil_S()
        If jinst = Null Then
            jinst = New PathUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PathUtil.jinit_PathUtil()
    End Method
    

    Function getInstance:PathUtil()
        Return PathUtil_S.jc().instance
    End Function
End Type

