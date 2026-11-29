' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses LogUtil CommonStrings StreamUtil AbFileInputStream Exception SimpleFileUtil BasicArrayList AbFile

Type FileUtil2 Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_FileUtil2_t:CommonStrings
    Field streamUtil_FileUtil2_t:StreamUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FileUtil2()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_FileUtil2_t = CommonStrings_S.getInstance()
        Self.streamUtil_FileUtil2_t = StreamUtil_S.getInstance()
    End Method
    

    Method jinit_FileUtil2:FileUtil2()
        Self.jfields_FileUtil2()
        Return Self
    End Method
    

    Method loadFileAsList:BasicArrayList(file:AbFile, max:Int, byteArray1:Int[])
        Local inputStream:AbFileInputStream = Null
        Try
            inputStream = AbFileInputStream_S.createFromAbFile(file)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_FileUtil2_t.EXCEPTION, Self, Self.commonStrings_FileUtil2_t.ADD, e)
        End Try
        Return SimpleFileUtil_S.getInstance().loadFileAsList(inputStream, max, byteArray1)
    End Method
End Type

Type FileUtil2_S
    Global jinst:FileUtil2_S
    Field instance:FileUtil2

    Function jc:FileUtil2_S()
        If jinst = Null Then
            jinst = New FileUtil2_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FileUtil2.jinit_FileUtil2()
    End Method
    

    Function getInstance:FileUtil2()
        Return FileUtil2_S.jc().instance
    End Function
End Type

