' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request
' juses AbeHttpRequestInfoData CommonSeps StringUtil HashMap Enumeration JInteger HttpServletRequest StdUtil BasicArrayListD BasicArrayList StringMaker

Type AbeHttpRequestInfo Extends JObject
    Field NAME_AbeHttpRequestInfo:String
    Field abeHttpRequestInfoData_AbeHttpRequestInfo_t:AbeHttpRequestInfoData
    Field commonSeps_AbeHttpRequestInfo_t:CommonSeps
    Field httpUserAgent_AbeHttpRequestInfo:String
    Field remoteAddress_AbeHttpRequestInfo:String
    Field remoteHost_AbeHttpRequestInfo:String
    Field remoteHostByAddr_AbeHttpRequestInfo:String
    Field remotePort_AbeHttpRequestInfo:String
    Field requestedFilePath_AbeHttpRequestInfo:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbeHttpRequestInfo()
        Self.NAME_AbeHttpRequestInfo = "AbeHttpRequestInfo"
        Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t = AbeHttpRequestInfoData_S.getInstance()
        Self.commonSeps_AbeHttpRequestInfo_t = CommonSeps_S.getInstance()
    End Method
    

    Method jinit_AbeHttpRequestInfo:AbeHttpRequestInfo(hashMap_l:HashMap)
        Self.jfields_AbeHttpRequestInfo()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Self.httpUserAgent_AbeHttpRequestInfo = stringUtil_l.getNonNull(String(hashMap_l.get(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.HTTP_USER_AGENT)))
        Self.remoteAddress_AbeHttpRequestInfo = stringUtil_l.getNonNull(String(hashMap_l.get(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.REMOTE_ADDRESS)))
        Self.remoteHost_AbeHttpRequestInfo = stringUtil_l.getNonNull(String(hashMap_l.get(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.REMOTE_HOST)))
        Self.remoteHostByAddr_AbeHttpRequestInfo = stringUtil_l.getNonNull(String(hashMap_l.get(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.REMOTE_HOST_BY_ADDRESS)))
        Self.remotePort_AbeHttpRequestInfo = stringUtil_l.getNonNull(String(hashMap_l.get(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.REMOTE_PORT)))
        Self.requestedFilePath_AbeHttpRequestInfo = stringUtil_l.getNonNull(String(hashMap_l.get(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.REQUEST_FILE_PATH)))
        Return Self
    End Method
    

    Method jinit_AbeHttpRequestInfo:AbeHttpRequestInfo(httpServletRequest_l:HttpServletRequest)
        Self.jfields_AbeHttpRequestInfo()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Self.httpUserAgent_AbeHttpRequestInfo = stringUtil_l.EMPTY_STRING
        Local enumuration:Enumeration = httpServletRequest_l.getHeaderNames()
        #jl1
        While enumuration.hasMoreElements()
            Local key:String = String(enumuration.nextElement())
            Local value:String = httpServletRequest_l.getHeader(key)
            If JR.indexOf(key, "user") >= 0 Then
                Self.httpUserAgent_AbeHttpRequestInfo = (("key: " + key) + " value: ") + value
            End If
        Wend
        Self.remoteHostByAddr_AbeHttpRequestInfo = stringUtil_l.EMPTY_STRING
        Self.remoteAddress_AbeHttpRequestInfo = httpServletRequest_l.getRemoteAddr()
        Self.remoteHost_AbeHttpRequestInfo = httpServletRequest_l.getRemoteHost()
        Self.requestedFilePath_AbeHttpRequestInfo = httpServletRequest_l.getServletPath()
        Self.remotePort_AbeHttpRequestInfo = JInteger_S.toString(httpServletRequest_l.getRemotePort())
        Return Self
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.HTTP_USER_AGENT, Self.httpUserAgent_AbeHttpRequestInfo)
        hashMap_l.put(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.REMOTE_ADDRESS, Self.remoteAddress_AbeHttpRequestInfo)
        hashMap_l.put(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.REMOTE_HOST, Self.remoteHost_AbeHttpRequestInfo)
        hashMap_l.put(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.REMOTE_HOST_BY_ADDRESS, Self.remoteHostByAddr_AbeHttpRequestInfo)
        hashMap_l.put(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.REMOTE_PORT, Self.remotePort_AbeHttpRequestInfo)
        hashMap_l.put(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.REQUEST_FILE_PATH, Self.requestedFilePath_AbeHttpRequestInfo)
        Return hashMap_l
    End Method
    

    Method toVector:BasicArrayList()
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        vector.add(Self.httpUserAgent_AbeHttpRequestInfo)
        vector.add(Self.remoteAddress_AbeHttpRequestInfo)
        vector.add(Self.remoteHost_AbeHttpRequestInfo)
        vector.add(Self.remoteHostByAddr_AbeHttpRequestInfo)
        vector.add(Self.remotePort_AbeHttpRequestInfo)
        vector.add(Self.requestedFilePath_AbeHttpRequestInfo)
        Return vector
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append(Self.NAME_AbeHttpRequestInfo).append(Self.commonSeps_AbeHttpRequestInfo_t.COLON_SEP).append(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.HTTP_USER_AGENT).append(Self.commonSeps_AbeHttpRequestInfo_t.COLON_SEP).append(Self.httpUserAgent_AbeHttpRequestInfo).append(Self.commonSeps_AbeHttpRequestInfo_t.SPACE).append(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.REMOTE_ADDRESS).append(Self.commonSeps_AbeHttpRequestInfo_t.COLON_SEP).append(Self.remoteAddress_AbeHttpRequestInfo).append(Self.commonSeps_AbeHttpRequestInfo_t.SPACE).append(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.REMOTE_HOST).append(Self.commonSeps_AbeHttpRequestInfo_t.COLON_SEP).append(Self.remoteHost_AbeHttpRequestInfo).append(Self.commonSeps_AbeHttpRequestInfo_t.SPACE).append(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.REMOTE_HOST_BY_ADDRESS).append(Self.commonSeps_AbeHttpRequestInfo_t.COLON_SEP).append(Self.remoteHostByAddr_AbeHttpRequestInfo).append(Self.commonSeps_AbeHttpRequestInfo_t.SPACE).append(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.REMOTE_PORT).append(Self.commonSeps_AbeHttpRequestInfo_t.COLON_SEP).append(Self.remotePort_AbeHttpRequestInfo).append(Self.commonSeps_AbeHttpRequestInfo_t.SPACE).append(Self.abeHttpRequestInfoData_AbeHttpRequestInfo_t.REQUEST_FILE_PATH).append(Self.commonSeps_AbeHttpRequestInfo_t.COLON_SEP).append(Self.requestedFilePath_AbeHttpRequestInfo).toString()
    End Method
End Type

Type AbeHttpRequestInfo_S
    Global jinst:AbeHttpRequestInfo_S

    Function jc:AbeHttpRequestInfo_S()
        If jinst = Null Then
            jinst = New AbeHttpRequestInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

