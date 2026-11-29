' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses LogUtil CommonStrings AbFileSystem FileOutputStream DataOutputStream LogConfigTypes LogConfigTypeFactory Exception JSystem

Type SmallInsert Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_SmallInsert_t:CommonStrings
    Field fileName_SmallInsert:String
    Field string__SmallInsert_t:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SmallInsert()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_SmallInsert_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_SmallInsert:SmallInsert(fileName:String)
        Self.jfields_SmallInsert()
        Self.fileName_SmallInsert = fileName
        Self.string__SmallInsert_t = AbFileSystem_S.getInstance().readAsString(fileName)
        Return Self
    End Method
    

    Method atBeginning:Int(text:String)
        Try
            Local idFile:FileOutputStream = New FileOutputStream.jinit_FileOutputStream(Self.fileName_SmallInsert)
            Local idOutData:DataOutputStream = New DataOutputStream.jinit_DataOutputStream(idFile)
            idOutData.writeBytes(text + Self.string__SmallInsert_t)
            Return True
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().IDLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_SmallInsert_t.EXCEPTION, Self, "insertAtBeginning", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method after:Int(text:String, after:String)
        Try
            Local index:Int = JR.indexOf(Self.string__SmallInsert_t, after)
            If index < 0 Then
                JR.out_println((("No such start: " + after) + " in: ") + Self.string__SmallInsert_t)
                Return False
            End If
            index = index + (after).Length
            Local start:String = (Self.string__SmallInsert_t)[0..index]
            Local end_:String = (Self.string__SmallInsert_t)[index + 1..(Self.string__SmallInsert_t).Length]
            Local idFile:FileOutputStream = New FileOutputStream.jinit_FileOutputStream(Self.fileName_SmallInsert)
            Local idOutData:DataOutputStream = New DataOutputStream.jinit_DataOutputStream(idFile)
            idOutData.writeBytes((start + text) + end_)
            idOutData.close()
            idFile.close()
            Return True
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().IDLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_SmallInsert_t.EXCEPTION, Self, "after", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method atEnd:Int(text:String)
        Try
            Local idFile:FileOutputStream = New FileOutputStream.jinit_FileOutputStream(Self.fileName_SmallInsert)
            Local idOutData:DataOutputStream = New DataOutputStream.jinit_DataOutputStream(idFile)
            idOutData.writeBytes(Self.string__SmallInsert_t + text)
            Return True
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().IDLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_SmallInsert_t.EXCEPTION, Self, "insertAtEnd", e)
            End If
            Return False
        End Try
        Return False
    End Method
End Type

Type SmallInsert_S
    Global jinst:SmallInsert_S

    Function jc:SmallInsert_S()
        If jinst = Null Then
            jinst = New SmallInsert_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

