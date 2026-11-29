' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses LogUtil CommonStrings AbFileInputStream DataInputStream Exception CommonSeps

Type LineReader Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_LineReader_t:CommonStrings
    Field fileName_LineReader:String
    Field string__LineReader_t:String
    Field index_LineReader:Int
    Field idFile_LineReader:AbFileInputStream
    Field idData_LineReader:DataInputStream

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LineReader()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_LineReader_t = CommonStrings_S.getInstance()
        Self.index_LineReader = 0
    End Method
    

    Method jinit_LineReader:LineReader(fileName:String)
        Self.jfields_LineReader()
        Try
            Local bytes:Int[] = New Int[100000]
            Self.fileName_LineReader = fileName
            Self.idFile_LineReader = New AbFileInputStream.jinit_AbFileInputStream(fileName)
            Self.idFile_LineReader.read(bytes)
            Self.string__LineReader_t = JR.newString(bytes)
        Catch e:Exception
            Self.logUtil_t.put("File: " + fileName, Self, "LineReader", e)
            If 1 Then
            End If
        End Try
        Return Self
    End Method
    

    Method hasNext:Int()
        Try
            Local nextIndex:Int = JR.indexOf(Self.string__LineReader_t, CommonSeps_S.getInstance().NEW_LINE, Self.index_LineReader)
            If nextIndex = -1 Then
                Return False
            End If
            Return True
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_LineReader_t.EXCEPTION, Self, "hasNext", e)
            If 1 Then
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method next_:String()
        Try
            Local nextIndex:Int = JR.indexOf(Self.string__LineReader_t, CommonSeps_S.getInstance().NEW_LINE, Self.index_LineReader)
            If nextIndex = -1 Then
                Throw New Exception.jinit_Exception("next() should have been called first")
            End If
            Local temp:String = (Self.string__LineReader_t)[Self.index_LineReader..nextIndex]
            Self.index_LineReader = nextIndex + 1
            Return temp
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_LineReader_t.EXCEPTION, Self, "next", e)
            If 1 Then
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type LineReader_S
    Global jinst:LineReader_S

    Function jc:LineReader_S()
        If jinst = Null Then
            jinst = New LineReader_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

