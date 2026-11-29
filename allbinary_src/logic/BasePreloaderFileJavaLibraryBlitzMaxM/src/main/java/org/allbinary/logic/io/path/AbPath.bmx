' Generated Code Do Not Modify
' package org.allbinary.logic.io.path
' juses StringUtil RuntimeException Exception CommonSeps AbPathData PathUtil StringValidationUtil FilePathData StringMaker FilePathUtil

Type AbPath Extends JObject
    Field commonSeps_AbPath_t:CommonSeps
    Field abPathData_AbPath_t:AbPathData
    Field abPathUtil_AbPath:PathUtil
    Field EMPTY_STRING_AbPath:String
    Field schema:String
    Field path_AbPath:String
    Field nameP:String
    Field hasSchemaP_AbPath:Int
    Field numberOfSeps_AbPath:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbPath()
        Self.commonSeps_AbPath_t = CommonSeps_S.getInstance()
        Self.abPathData_AbPath_t = AbPathData_S.getInstance()
        Self.abPathUtil_AbPath = PathUtil_S.getInstance()
        Self.EMPTY_STRING_AbPath = StringUtil_S.getInstance().EMPTY_STRING
        Self.schema = Self.EMPTY_STRING_AbPath
        Self.path_AbPath = Self.EMPTY_STRING_AbPath
        Self.nameP = Self.EMPTY_STRING_AbPath
        Self.hasSchemaP_AbPath = False
        Self.numberOfSeps_AbPath = 0
    End Method
    

    Method jinit_AbPath:AbPath(aPath:String, name:String)
        Self.jfields_AbPath()
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        If (Not stringValidationUtil_l.isEmpty(aPath)) Then
            Self.schema = Self.getSchema(aPath)
            Self.nameP = name
            Self.path_AbPath = Self.abPathUtil_AbPath.adjustEnd(Self.abPathUtil_AbPath.adjust(Self.getPathFromPath(aPath)))
        Else
            Self.init()
            If (Not stringValidationUtil_l.isEmpty(name)) Then
                Self.nameP = name
            End If
        End If
        Return Self
    End Method
    

    Method init()
        Self.schema = Self.EMPTY_STRING_AbPath
        Self.setPath(Self.abPathData_AbPath_t.SEPARATOR)
        Self.nameP = Self.EMPTY_STRING_AbPath
    End Method
    

    Method getSchema:String(aPath:String)
        Local beginIndex:Int = JR.indexOf(aPath, Self.commonSeps_AbPath_t.COLON)
        If beginIndex >= 0 Then
            Self.hasSchemaP_AbPath = True
            Return (aPath)[0..beginIndex]
        End If
        Self.hasSchemaP_AbPath = False
        Return Self.EMPTY_STRING_AbPath
    End Method
    

    Method hasSchema:Int()
        Return Self.hasSchemaP_AbPath
    End Method
    

    Method getPathFromPath:String(aPath:String)
        Local filePathData_l:FilePathData = FilePathData_S.getInstance()
        Local tempPath:String = aPath
        If (Not Self.hasSchema()) Then
            tempPath = Self.abPathUtil_AbPath.adjustStart(tempPath)
        Else
            Local beginIndex:Int = JR.indexOf(tempPath, Self.commonSeps_AbPath_t.COLON)
            If beginIndex >= 0 Then
                beginIndex :+ 1
                #jl1
                While ((tempPath)[beginIndex] = Self.abPathData_AbPath_t.SEPARATORCHAR) Or ((tempPath)[beginIndex] = filePathData_l.SEPARATORCHAR)
                    beginIndex :+ 1
                    Self.numberOfSeps_AbPath :+ 1
                    If Self.numberOfSeps_AbPath > 2 Then
                        Throw New Exception.jinit_Exception("Should Not Have More Than Two Seps")
                    End If
                Wend
                tempPath = (tempPath)[beginIndex..(tempPath).Length]
            End If
        End If
        Return tempPath
    End Method
    

    Method setName(name:String)
        Self.nameP = name
    End Method
    

    Method getName:String()
        Return Self.nameP
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If Self.hasSchema() Then
            stringBuffer.append(Self.schema)
            stringBuffer.append(AbPath_S.jc().NETWORK_SEP)
        End If
        stringBuffer.append(Self.getPath())
        stringBuffer.append(Self.nameP)
        Return stringBuffer.toString()
    End Method
    

    Method toFileSystemString:String()
        If Self.hasSchema() Then
            Local filePathData_l:FilePathData = FilePathData_S.getInstance()
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.schema)
            stringBuffer.append(Self.commonSeps_AbPath_t.COLON)
            stringBuffer.append(filePathData_l.PATH_START)
            stringBuffer.append(FilePathUtil_S.adjust(Self.getPath()))
            stringBuffer.append(Self.nameP)
            Return stringBuffer.toString()
        Else
            Return (FilePathUtil_S.adjust(Self.getPath()) + Self.nameP)
        End If
        Return ""
    End Method
    

    Method getPath:String()
        Return Self.path_AbPath
    End Method
    

    Method setPath(path:String)
        Self.path_AbPath = path
    End Method
End Type

Type AbPath_S
    Global jinst:AbPath_S
    Field NETWORK_SEP:String

    Function jc:AbPath_S()
        If jinst = Null Then
            jinst = New AbPath_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NETWORK_SEP = ":/"
    End Method
    

    Function createAbPath:AbPath()
        Try
            Local EMPTY_STRING:String = StringUtil_S.getInstance().EMPTY_STRING
            Return New AbPath.jinit_AbPath(EMPTY_STRING, EMPTY_STRING)
        Catch ex:Exception
            Throw New RuntimeException.jinit_RuntimeException()
        End Try
        Return Null
    End Function
End Type

