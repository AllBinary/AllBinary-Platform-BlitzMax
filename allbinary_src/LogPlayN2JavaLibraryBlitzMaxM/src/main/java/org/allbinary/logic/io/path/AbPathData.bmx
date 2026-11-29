' Generated Code Do Not Modify
' package org.allbinary.logic.io.path
' juses CommonSeps StringUtil FilePathData

Type AbPathData Extends JObject
    Field EXTENSION_SEP:String
    Field SEPARATORCHAR:Int
    Field SEPARATOR:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbPathData()
        Self.EXTENSION_SEP = CommonSeps_S.getInstance().PERIOD
        Self.SEPARATORCHAR = Asc("/")
        Self.SEPARATOR = CommonSeps_S.getInstance().FORWARD_SLASH
    End Method
    

    Method jinit_AbPathData:AbPathData()
        Self.jfields_AbPathData()
        Return Self
    End Method
    

    Method getExtensionIndex:Int(filePath:String)
        Local indexOfFileExtensionDelmiter:Int = JR.lastIndexOf(filePath, Self.EXTENSION_SEP)
        Local indexOfLatDelimiter:Int = JR.lastIndexOf(filePath, Chr(Self.SEPARATORCHAR))
        If indexOfFileExtensionDelmiter < 0 Then
            Return -1
        End If
        If indexOfFileExtensionDelmiter < indexOfLatDelimiter Then
            Return -1
        End If
        Return indexOfFileExtensionDelmiter
    End Method
    

    Method getExtensionWithDot:String(filePath:String)
        Local indexOfFileExtensionDelmiter:Int = Self.getExtensionIndex(filePath)
        Local extension:String = StringUtil_S.getInstance().EMPTY_STRING
        If indexOfFileExtensionDelmiter >= 0 Then
            extension = (filePath)[indexOfFileExtensionDelmiter..]
        End If
        Return extension
    End Method
    

    Method getExtension:String(filePath:String)
        Local indexOfFileExtensionDelmiter:Int = Self.getExtensionIndex(filePath)
        Local extension:String = StringUtil_S.getInstance().EMPTY_STRING
        If indexOfFileExtensionDelmiter >= 0 Then
            extension = (filePath)[indexOfFileExtensionDelmiter + 1..]
        End If
        Return extension
    End Method
    

    Method getNameFromPath:String(path:String)
        Local endIndex:Int = JR.lastIndexOf(path, Chr(Self.SEPARATORCHAR))
        If endIndex < 0 Then
            endIndex = JR.lastIndexOf(path, Chr(FilePathData_S.getInstance().SEPARATORCHAR))
        End If
        If endIndex < 0 Then
            Return path
        End If
        If (path).Length = (endIndex + 1) Then
            Local categoryName:String = (path)[0..endIndex]
            Return Self.getNameFromPath(categoryName)
        Else
            Local categoryName:String = (path)[endIndex + 1..]
            Return categoryName
        End If
        Return ""
    End Method
    

    Method removeNameFromPath:String(path:String)
        Local endIndex:Int = JR.lastIndexOf(path, Chr(Self.SEPARATORCHAR))
        If endIndex < 0 Then
            endIndex = JR.lastIndexOf(path, Chr(FilePathData_S.getInstance().SEPARATORCHAR))
        End If
        If endIndex < 0 Then
            Return StringUtil_S.getInstance().EMPTY_STRING
        End If
        If (path).Length = (endIndex + 1) Then
            Return Self.removeNameFromPath((path)[0..endIndex - 1])
        Else
            Local pathWithoutName:String = (path)[0..endIndex]
            Return pathWithoutName
        End If
        Return ""
    End Method
End Type

Type AbPathData_S
    Global jinst:AbPathData_S
    Field instance:AbPathData

    Function jc:AbPathData_S()
        If jinst = Null Then
            jinst = New AbPathData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AbPathData.jinit_AbPathData()
    End Method
    

    Function getInstance:AbPathData()
        Return AbPathData_S.jc().instance
    End Function
End Type

