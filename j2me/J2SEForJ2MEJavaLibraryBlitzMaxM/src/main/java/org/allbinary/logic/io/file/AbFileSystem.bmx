' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses LogUtil CommonStrings File StringUtil NullUtil FileInputStream InputStream Exception JSystem

Type AbFileSystem Extends JObject
    Field logUtil_AbFileSystem_t:LogUtil
    Field commonStrings_AbFileSystem_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbFileSystem()
        Self.logUtil_AbFileSystem_t = LogUtil_S.getInstance()
        Self.commonStrings_AbFileSystem_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_AbFileSystem:AbFileSystem()
        Self.jfields_AbFileSystem()
        Return Self
    End Method
    

    Method isDirectoryOrFile:Int(path:String)
        Local file_l:File = New File.jinit_File(path)
        Return (file_l.isDirectory() Or file_l.isFile())
    End Method
    

    Method isDirectory:Int(path:String)
        Return New File.jinit_File(path).isDirectory()
    End Method
    

    Method getFilesAsStringArrayForPath:String[](currentDirPath:String)
        Local file_l:File = New File.jinit_File(currentDirPath)
        If file_l.exists() Then
            Return file_l.list()
        Else
            Return StringUtil_S.getInstance().getArrayInstance()
        End If
        Return Null
    End Method
    

    Method readAsString:String(fileName:String)
        Local bytes:Int[] = New Int[1000000]
        Return Self.readAsString(fileName, bytes)
    End Method
    

    Method readAsString:String(fileName:String, bytes:Int[])
        Local closeable:Object = NullUtil_S.getInstance().NULL_OBJECT
        Try
            Local idFile:InputStream = New FileInputStream.jinit_FileInputStream(fileName)
            closeable = idFile
            Local size:Int = idFile.read(bytes)
            If size > 0 Then
                Return JR.newString(bytes, 0, size)
            End If
        Catch e:Exception
            Self.logUtil_AbFileSystem_t.put(Self.commonStrings_AbFileSystem_t.EXCEPTION_t, Self, "readAsString", e)
        Finally
            Self.close(closeable)
        End Try
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method close:Int(closeable:Object)
        Try
            If closeable <> Null Then
                Local inputStream_l:InputStream = (InputStream(closeable))
                inputStream_l.close()
            End If
            Return True
        Catch e:Exception
            Self.logUtil_AbFileSystem_t.put(Self.commonStrings_AbFileSystem_t.EXCEPTION_t, Self, Self.commonStrings_AbFileSystem_t.CLOSE, e)
            Return False
        End Try
        Return False
    End Method
End Type

Type AbFileSystem_S
    Global jinst:AbFileSystem_S
    Field instance:AbFileSystem

    Function jc:AbFileSystem_S()
        If jinst = Null Then
            jinst = New AbFileSystem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AbFileSystem.jinit_AbFileSystem()
    End Method
    

    Function getInstance:AbFileSystem()
        Return AbFileSystem_S.jc().instance
    End Function
    

    Function main(args:String[])
        Local isDirectory:Int = AbFileSystem_S.getInstance().isDirectory("c:")
        JR.out_println("isDirectory: " + JR.bstr(isDirectory))
    End Function
End Type

