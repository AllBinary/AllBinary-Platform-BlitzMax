' Generated Code Do Not Modify
' package org.allbinary.data.resource
' juses LogUtil CommonStrings InputStream StringMaker CommonSeps Exception JInteger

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
    

    Method getResourceAsStream:InputStream(resource:String)
        Local inputStream_l:InputStream = InputStream(JR.getResourceAsStream(resource))
        If inputStream_l = Null Then
            inputStream_l = Self.getResourceAsStreamAtStart(resource, 2)
            If inputStream_l = Null Then
                inputStream_l = Self.getResourceAsStreamAtStart(resource, 1)
                If inputStream_l = Null Then
                    Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
                    Local index:Int = JR.lastIndexOf(resource, Chr(Asc("/")))
                    Local resourcePath:String = (resource)[index + 1..]
                    inputStream_l = InputStream(JR.getResourceAsStream(resourcePath))
                    If inputStream_l = Null Then
                        resourcePath = (resource)[index..]
                        inputStream_l = InputStream(JR.getResourceAsStream(resourcePath))
                        If inputStream_l = Null Then
                            Local RES:String = "res"
                            resourcePath = stringMaker_l.append(RES).append((resource)[index..]).toString()
                            inputStream_l = InputStream(JR.getResourceAsStream(resourcePath))
                            If inputStream_l = Null Then
                                stringMaker_l.delete_(0, stringMaker_l.length())
                                resourcePath = stringMaker_l.append("/").append(RES).append((resource)[index..]).toString()
                                inputStream_l = InputStream(JR.getResourceAsStream(resourcePath))
                                Local COLON:String = CommonSeps_S.getInstance().COLON
                                If inputStream_l = Null Then
                                    stringMaker_l.delete_(0, stringMaker_l.length())
                                    resourcePath = stringMaker_l.append(RES).append(COLON).append((resource)[index..]).toString()
                                    inputStream_l = InputStream(JR.getResourceAsStream(resourcePath))
                                    If inputStream_l = Null Then
                                        stringMaker_l.delete_(0, stringMaker_l.length())
                                        resourcePath = stringMaker_l.append(RES).append(COLON).append((resource)[index + 1..]).toString()
                                        inputStream_l = InputStream(JR.getResourceAsStream(resourcePath))
                                        If inputStream_l = Null Then
                                            Local RESOURCE_STRING:String = "resource"
                                            stringMaker_l.delete_(0, stringMaker_l.length())
                                            resourcePath = stringMaker_l.append(RESOURCE_STRING).append(COLON).append((resource)[index..]).toString()
                                            inputStream_l = InputStream(JR.getResourceAsStream(resourcePath))
                                            If inputStream_l = Null Then
                                                stringMaker_l.delete_(0, stringMaker_l.length())
                                                resourcePath = stringMaker_l.append(RESOURCE_STRING).append(COLON).append((resource)[index + 1..]).toString()
                                                inputStream_l = InputStream(JR.getResourceAsStream(resourcePath))
                                                If inputStream_l = Null Then
                                                    stringMaker_l.delete_(0, stringMaker_l.length())
                                                    Throw New Exception.jinit_Exception(stringMaker_l.append("Unable to obtain: ").append(resource).toString())
                                                End If
                                            End If
                                        End If
                                    End If
                                End If
                            End If
                        End If
                    End If
                End If
            End If
        End If
        Return inputStream_l
    End Method
    

    Method getResourceAsStreamAtStart:InputStream(resource:String, startIndex:Int)
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Local index:Int = JR.indexOf(resource, CommonSeps_S.getInstance().COLON)
        Local resourcePath:String = (resource)[index + startIndex..]
        Local inputStream_l:InputStream = InputStream(JR.getResourceAsStream(resourcePath))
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

