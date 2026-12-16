' Generated Code Do Not Modify
' package org.allbinary.data.resource
' juses NullUtil LogUtil CommonStrings StringMaker ClassLoader InputStream Exception CommonSeps Thread JInteger

Type ResourceUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ResourceUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ResourceUtil:ResourceUtil()
        Self.jfields_ResourceUtil()
        Return Self
    End Method
    

    Method setLoadingPaths(path:String, ext:String)
        Self.logUtil_t.putF(CommonStrings_S.getInstance().NOT_IMPLEMENTED, Self, "setLoadingPaths")
    End Method
    

    Method setClassLoader(classLoader_l:ClassLoader)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Resource Loader: ").append(JR.className(classLoader_l)).toString(), Self, "setClassLoader")
        ResourceUtil_S.jc().classLoader_t = classLoader_l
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
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local index:Int = JR.indexOf(resource, commonSeps_l.COLON)
        Local resourcePath:String = (resource)[index + startIndex..]
        Local inputStream_l:InputStream = InputStream(JR.getResourceAsStream(resourcePath))
        If inputStream_l <> Null Then
            Return inputStream_l
        End If
        Local classLoader_l:ClassLoader = jcast_ResourceUtil_classloader(ResourceUtil_S.jc().classLoader_t)
        inputStream_l = InputStream(classLoader_l.getResourceAsStream(resourcePath))
        If inputStream_l <> Null Then
            Return inputStream_l
        End If
        inputStream_l = InputStream(Thread_S.currentThread().getContextClassLoader().getResourceAsStream(resourcePath))
        If inputStream_l <> Null Then
            Return inputStream_l
        End If
        Return inputStream_l
    End Method
    

    Method addResource(resource:String, value:JInteger)
    End Method
End Type

Type ResourceUtil_S
    Global jinst:ResourceUtil_S
    Field classLoader_t:Object
    Field instance:ResourceUtil

    Function jc:ResourceUtil_S()
        If jinst = Null Then
            jinst = New ResourceUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.classLoader_t = NullUtil_S.getInstance().NULL_OBJECT
        Self.instance = New ResourceUtil.jinit_ResourceUtil()
    End Method
    

    Function getInstance:ResourceUtil()
        Return ResourceUtil_S.jc().instance
    End Function
End Type

Function jcast_ResourceUtil_classloader:ClassLoader(o:Object)
    Return ClassLoader(o)
End Function

