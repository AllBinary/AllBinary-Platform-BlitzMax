' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses LogUtil NullOutputStream OutputStream NullWriter Writer NullReader Reader CommonStrings NullUtil StreamUtil BasicArrayList InputStream BasicArrayListD ByteArrayOutputStream Exception StringMaker

Type SimpleFileUtil Extends JObject
    Field logUtil_t:LogUtil
    Field NULL_WRITER:Writer
    Field NULL_READER:Reader
    Field commonStrings_SimpleFileUtil_t:CommonStrings
    Field nullUtil_SimpleFileUtil_t:NullUtil
    Field streamUtil_SimpleFileUtil_t:StreamUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SimpleFileUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.NULL_WRITER = SimpleFileUtil_S.nullWriter()
        Self.NULL_READER = SimpleFileUtil_S.nullReader()
        Self.commonStrings_SimpleFileUtil_t = CommonStrings_S.getInstance()
        Self.nullUtil_SimpleFileUtil_t = NullUtil_S.getInstance()
        Self.streamUtil_SimpleFileUtil_t = StreamUtil_S.getInstance()
    End Method

    Method jinit_SimpleFileUtil:SimpleFileUtil()
        Self.jfields_SimpleFileUtil()
        Return Self
    End Method
    

    Method loadFileAsList:BasicArrayList(inputStream_l:InputStream, max:Int, byteArray1:Int[])
        Return Self.loadFileAsListReturnLine(inputStream_l, max, byteArray1, 0)
    End Method
    

    Method loadFileAsListReturnLine:BasicArrayList(inputStream_l:InputStream, max:Int, byteArray1:Int[], includeReturnLine:Int)
        Local stringList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        If inputStream_l = Null Then
            Return stringList
        End If
        Local byteArray:Int[] = Self.nullUtil_SimpleFileUtil_t.NULL_BYTE_ARRAY
        Try
            Local outputStream2:ByteArrayOutputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream(max)
            byteArray = Self.streamUtil_SimpleFileUtil_t.getByteArray(inputStream_l, outputStream2, byteArray1)
            Self.streamUtil_SimpleFileUtil_t.close(inputStream_l)
        Catch e:Exception
            Self.streamUtil_SimpleFileUtil_t.close(inputStream_l)
            Self.logUtil_t.put(Self.commonStrings_SimpleFileUtil_t.EXCEPTION_t, Self, Self.commonStrings_SimpleFileUtil_t.ADD, e)
        End Try
        If byteArray = Null Then
            Return stringList
        End If
        Local size:Int = byteArray.Length
        Local index:Int = 0
        Local startIndex:Int = 0
        Local returnLine:Int = 0
        #jl1
        While index < size
            startIndex = index
            #jl2
            While (index < (size - 1)) And (byteArray[index] <> JR.toByte(Int(10)))
                index :+ 1
            Wend
            If includeReturnLine = 0 Then
                If (index > 0) And (byteArray[index - 1] = JR.toByte(Int(13))) Then
                    returnLine = 1
                Else
                    returnLine = 0
                End If
            End If
            Local s:String = JR.newString(byteArray, startIndex, (((index + includeReturnLine) - returnLine) - startIndex))
            stringList.add(s)
            index :+ 1
        Wend
        Return stringList
    End Method
    

    Method createStringFromArrayOfStrings:String(stringArray:String[])
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Local size:Int = stringArray.Length
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            stringMaker_l.append(stringArray[index])
                index :+ 1
            Wend
        End If
        Return stringMaker_l.toString()
    End Method
End Type

Type SimpleFileUtil_S
    Global jinst:SimpleFileUtil_S
    Field instance:SimpleFileUtil

    Function jc:SimpleFileUtil_S()
        If jinst = Null Then
            jinst = New SimpleFileUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SimpleFileUtil.jinit_SimpleFileUtil()
    End Method
    

    Function getInstance:SimpleFileUtil()
        Return SimpleFileUtil_S.jc().instance
    End Function
    

    Function nullOutputStream:OutputStream()
        Return NullOutputStream_S.jc().NULL_OUTPUT_STREAM
    End Function
    

    Function nullWriter:Writer()
        Return NullWriter_S.jc().NULL_WRITER
    End Function
    

    Function nullReader:Reader()
        Return NullReader_S.jc().NULL_READER
    End Function
End Type

