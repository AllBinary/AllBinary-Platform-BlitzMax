' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses LogUtil CommonStrings SimpleFileUtil OutputStream LicenseInitInfoUtil StringUtil FileFactory Exception StreamUtil ResourceUtil InputStream FileStreamFactory

Type LicenseServerInitFileUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_LicenseServerInitFileUtil_t:CommonStrings
    Field NULL_OUTPUT_STREAM_LicenseServerInitFileUtil:OutputStream

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LicenseServerInitFileUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_LicenseServerInitFileUtil_t = CommonStrings_S.getInstance()
        Self.NULL_OUTPUT_STREAM_LicenseServerInitFileUtil = SimpleFileUtil_S.nullOutputStream()
    End Method

    Method jinit_LicenseServerInitFileUtil:LicenseServerInitFileUtil()
        Self.jfields_LicenseServerInitFileUtil()
        Return Self
    End Method
    

    Method init()
        Try
            Local filePath:String = LicenseInitInfoUtil_S.getInstance().INITFILENAME
            LicenseInitInfoUtil_S.getInstance().setFilePath(StringUtil_S.getInstance().EMPTY_STRING)
            If FileFactory_S.getInstance().isFile(filePath) Then
                Self.logUtil_t.putF("Using Existing License File", Self, Self.commonStrings_LicenseServerInitFileUtil_t.INIT)
            Else
                Self.write()
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_LicenseServerInitFileUtil_t.EXCEPTION_t, Self, Self.commonStrings_LicenseServerInitFileUtil_t.INIT, e)
        End Try
    End Method
    

    Method write()
        Local fileOutputStream:OutputStream = Self.NULL_OUTPUT_STREAM_LicenseServerInitFileUtil
        Try
            Local resourceUtil_l:ResourceUtil = ResourceUtil_S.getInstance()
            Local filePath:String = LicenseInitInfoUtil_S.getInstance().INITFILENAME
            Local inputStream_l:InputStream = resourceUtil_l.getResourceAsStream(filePath)
            Self.logUtil_t.putF("Writing Default License File", Self, Self.commonStrings_LicenseServerInitFileUtil_t.INIT)
            Local fileStreamFactory_l:FileStreamFactory = FileStreamFactory_S.getInstance()
            fileOutputStream = fileStreamFactory_l.getFileOutputStreamInstance(StringUtil_S.getInstance().EMPTY_STRING, filePath)
            Local b:Int = 0
            Local index:Int = 0
            #jl1
            While jr_true
                b = inputStream_l.read()
                If b = -1 Then
                    Exit jl1
                End If
                fileOutputStream.write(b)
                index :+ 1
            Wend
            Self.logUtil_t.putF("Wrote Bytes: " + String(index), Self, Self.commonStrings_LicenseServerInitFileUtil_t.INIT)
            fileOutputStream.flush()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_LicenseServerInitFileUtil_t.EXCEPTION_t, Self, Self.commonStrings_LicenseServerInitFileUtil_t.INIT, e)
        Finally
            StreamUtil_S.getInstance().close(fileOutputStream)
        End Try
    End Method
End Type

Type LicenseServerInitFileUtil_S
    Global jinst:LicenseServerInitFileUtil_S

    Function jc:LicenseServerInitFileUtil_S()
        If jinst = Null Then
            jinst = New LicenseServerInitFileUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

