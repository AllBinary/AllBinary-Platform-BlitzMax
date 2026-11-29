' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses LogUtil CommonStrings AbFileSystem FileOutputStream DataOutputStream LogConfigTypes LogConfigTypeFactory Exception

Type SmallDelete Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_SmallDelete_t:CommonStrings
    Field fileName_SmallDelete:String
    Field string__SmallDelete_t:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SmallDelete()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_SmallDelete_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_SmallDelete:SmallDelete(fileName:String)
        Self.jfields_SmallDelete()
        Self.fileName_SmallDelete = fileName
        Self.string__SmallDelete_t = AbFileSystem_S.getInstance().readAsString(fileName)
        Return Self
    End Method
    

    Method deleteAtStart:Int(start:String, end_:String)
        Try
            Local beginIndex:Int = 0
            Local endIndex:Int = 0
            beginIndex = JR.indexOf(Self.string__SmallDelete_t, start)
            endIndex = JR.indexOf(Self.string__SmallDelete_t, end_)
            If ((((endIndex > beginIndex) And (beginIndex >= 0)) And (endIndex >= 0)) And (beginIndex < 10)) And (endIndex < 525) Then
                Local text:String = (Self.string__SmallDelete_t)[endIndex..(Self.string__SmallDelete_t).Length]
                Local idFile:FileOutputStream = New FileOutputStream.jinit_FileOutputStream(Self.fileName_SmallDelete)
                Local idOutData:DataOutputStream = New DataOutputStream.jinit_DataOutputStream(idFile)
                idOutData.writeBytes(text)
                Return True
            End If
            Return False
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().IDLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_SmallDelete_t.EXCEPTION, Self, "deleteAtStart", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method deleteBetween:Int(start:String, end_:String, newText:String)
        Try
            Local beginIndex:Int = 0
            Local endIndex:Int = 0
            beginIndex = JR.indexOf(Self.string__SmallDelete_t, start)
            endIndex = JR.indexOf(Self.string__SmallDelete_t, end_)
            If ((((endIndex > beginIndex) And (beginIndex >= 0)) And (endIndex >= 0)) And (beginIndex < 50)) And (endIndex < 425) Then
                Local newStart:String = (Self.string__SmallDelete_t)[0..beginIndex]
                Local text:String = (Self.string__SmallDelete_t)[endIndex + (end_).Length..(Self.string__SmallDelete_t).Length]
                Local idFile:FileOutputStream = New FileOutputStream.jinit_FileOutputStream(Self.fileName_SmallDelete)
                Local idOutData:DataOutputStream = New DataOutputStream.jinit_DataOutputStream(idFile)
                idOutData.writeBytes((newStart + newText) + text)
                Return True
            End If
            Return False
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().IDLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_SmallDelete_t.EXCEPTION, Self, "deleteAtStart", e)
            End If
            Return False
        End Try
        Return False
    End Method
End Type

Type SmallDelete_S
    Global jinst:SmallDelete_S

    Function jc:SmallDelete_S()
        If jinst = Null Then
            jinst = New SmallDelete_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

