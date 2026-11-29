' Generated Code Do Not Modify
' package org.allbinary.data.resource
' juses LogUtil StringUtil ClassLoader InputStream Exception StringMaker FileInputStream StreamUtil ByteArrayOutputStream ByteArrayInputStream JInteger

Type ResourceUtil Extends JObject
    Field logUtil_t:LogUtil
    Field path_ResourceUtil:String
    Field ext_ResourceUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ResourceUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.path_ResourceUtil = StringUtil_S.getInstance().EMPTY_STRING
        Self.ext_ResourceUtil = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_ResourceUtil:ResourceUtil()
        Self.jfields_ResourceUtil()
        Return Self
    End Method
    

    Method setLoadingPaths(path:String, ext:String)
        Self.path_ResourceUtil = path
        Self.ext_ResourceUtil = ext
    End Method
    

    Method setClassLoader(classLoader_l:ClassLoader)
    End Method
    

    Method getResourceAsStream:InputStream(resource:String)
        Local inputStream_l:InputStream = Self.getResourceAsStreamAtStart(resource, 2)
        If inputStream_l = Null Then
            inputStream_l = Self.getResourceAsStreamAtStart(resource, 1)
            If inputStream_l = Null Then
                Throw New Exception.jinit_Exception(New StringMaker.jinit_StringMaker().append("Unable to obtain: ").append(resource).toString())
            End If
        End If
        Return inputStream_l
    End Method
    

    Method getResourceAsStreamAtStart:InputStream(resource:String, startIndex:Int)
        Local inputStream_l:InputStream = New FileInputStream.jinit_FileInputStream(New StringMaker.jinit_StringMaker().append(Self.path_ResourceUtil).append(resource).append(Self.ext_ResourceUtil).toString())
        If inputStream_l <> Null Then
            Local byteArray:Int[] = New Int[inputStream_l.available()]
            StreamUtil_S.getInstance().getByteArray(inputStream_l, New ByteArrayOutputStream.jinit_ByteArrayOutputStream(), byteArray)
            Return New ByteArrayInputStream.jinit_ByteArrayInputStream(byteArray)
        End If
        Return inputStream_l
    End Method
    

    Method addResource(resource:String, value:JInteger)
    End Method
End Type

Type ResourceUtil_S
    Global jinst:ResourceUtil_S
    Field instance:ResourceUtil

    Function jc:ResourceUtil_S()
        If jinst = Null Then
            jinst = New ResourceUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ResourceUtil.jinit_ResourceUtil()
    End Method
    

    Function getInstance:ResourceUtil()
        Return ResourceUtil_S.jc().instance
    End Function
End Type

