' Generated Code Do Not Modify
' package org.allbinary.logic.io.file.path
' juses LogUtil AbPathData FilePathData AbFilePath Exception AbPath LogConfigTypes LogConfigTypeFactory StringValidationUtil StringUtil

Type AbPathUtilOld Extends JObject
    Field logUtil_t:LogUtil
    Field abPathData_AbPathUtilOld_t:AbPathData
    Field filePathData_AbPathUtilOld_t:FilePathData

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbPathUtilOld()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.abPathData_AbPathUtilOld_t = AbPathData_S.getInstance()
        Self.filePathData_AbPathUtilOld_t = FilePathData_S.getInstance()
    End Method
    

    Method jinit_AbPathUtilOld:AbPathUtilOld()
        Self.jfields_AbPathUtilOld()
        Return Self
    End Method
    

    Method getExtension:String(abFilePath_l:AbFilePath)
        Return Self.getExtension(abFilePath_l.toString())
    End Method
    

    Method getExtension:String(abPath_l:AbPath)
        Return Self.getExtension(abPath_l.toString())
    End Method
    

    Method getExtension:String(filePath:String)
        If (filePath).Length < AbPathUtilOld_S.jc().MIN Then
            Throw New Exception.jinit_Exception("Could not be a file path since its less that 4 characters")
        End If
        Local beginIndex:Int = (filePath).Length - AbPathUtilOld_S.jc().MIN
        Local extension:String = (filePath)[beginIndex + 1..]
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("FileExtension: " + extension, Self, "getExtension()")
        End If
        Return extension
    End Method
    

    Method getWithoutExtension:String(abFilePath_l:AbFilePath)
        Return Self.getWithoutExtension(abFilePath_l.toString())
    End Method
    

    Method getWithoutExtension:String(abPath_l:AbPath)
        Return Self.getWithoutExtension(abPath_l.toString())
    End Method
    

    Method getWithoutExtension:String(filePath:String)
        If (filePath).Length < AbPathUtilOld_S.jc().MIN Then
            Throw New Exception.jinit_Exception("Could not be a file path since its less that 4 characters")
        End If
        Local endIndex:Int = (filePath).Length - AbPathUtilOld_S.jc().MIN
        Local pathWithoutExtension:String = (filePath)[0..endIndex]
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("FileWithoutExtension: " + pathWithoutExtension, Self, "getWithoutExtension()")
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
        If (path)[0] = Self.abPathData_AbPathUtilOld_t.SEPARATORCHAR Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isValidEnd:Int(path:String)
        If StringValidationUtil_S.getInstance().isEmpty(path) Then
            Return False
        End If
        If (path)[(path).Length - 1] = Self.abPathData_AbPathUtilOld_t.SEPARATORCHAR Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method adjustStart:String(path:String)
        If (Not Self.isValidStart(path)) Then
            path = Self.abPathData_AbPathUtilOld_t.SEPARATOR + path
        End If
        Return path
    End Method
    

    Method adjustEnd:String(path:String)
        If (Not Self.isValidEnd(path)) Then
            path = path + Self.abPathData_AbPathUtilOld_t.SEPARATOR
        End If
        Return path
    End Method
    

    Method adjust:String(path:String)
        If StringValidationUtil_S.getInstance().isEmpty(path) Then
            Return Self.abPathData_AbPathUtilOld_t.SEPARATOR
        End If
        If JR.indexOf(path, "\") >= 0 Then
            path = (path).Replace(Chr(92), Chr(Self.abPathData_AbPathUtilOld_t.SEPARATORCHAR))
        End If
        Return path
    End Method
    

    Method getNameFromPath:String(categoryPath:String)
        Local endIndex:Int = JR.lastIndexOf(categoryPath, Self.abPathData_AbPathUtilOld_t.SEPARATOR)
        If endIndex < 0 Then
            endIndex = JR.lastIndexOf(categoryPath, Chr(Self.filePathData_AbPathUtilOld_t.SEPARATORCHAR))
        End If
        If endIndex < 0 Then
            Return categoryPath
        End If
        If (categoryPath).Length = (endIndex + 1) Then
            Local categoryName:String = (categoryPath)[0..endIndex]
            Return Self.getNameFromPath(categoryName)
        Else
            Local categoryName:String = (categoryPath)[endIndex + 1..]
            Return categoryName
        End If
        Return ""
    End Method
    

    Method removeNameFromPath:AbPath(categoryPath:String)
        Local endIndex:Int = JR.lastIndexOf(categoryPath, Self.abPathData_AbPathUtilOld_t.SEPARATOR)
        If endIndex < 0 Then
            endIndex = JR.lastIndexOf(categoryPath, Chr(Self.filePathData_AbPathUtilOld_t.SEPARATORCHAR))
        End If
        If endIndex < 0 Then
            Return AbPath_S.createAbPath()
        End If
        If (categoryPath).Length = (endIndex + 1) Then
            Return Self.removeNameFromPath((categoryPath)[0..endIndex - 1])
        Else
            Local categoryName:String = (categoryPath)[0..endIndex]
            Return New AbPath.jinit_AbPath(categoryName, StringUtil_S.getInstance().EMPTY_STRING)
        End If
        Return Null
    End Method
End Type

Type AbPathUtilOld_S
    Global jinst:AbPathUtilOld_S
    Field instance:AbPathUtilOld
    Field MIN:Int

    Function jc:AbPathUtilOld_S()
        If jinst = Null Then
            jinst = New AbPathUtilOld_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AbPathUtilOld.jinit_AbPathUtilOld()
        Self.MIN = 4
    End Method
    

    Function getInstance:AbPathUtilOld()
        Return AbPathUtilOld_S.jc().instance
    End Function
End Type

