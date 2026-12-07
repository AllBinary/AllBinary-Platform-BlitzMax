' Generated Code Do Not Modify
' package org.allbinary.data.resource
' juses LogUtil NullUtil StdUtil ABHashtable CommonStrings Context Activity JInteger DebugFactory NoDebug_ PreLogUtil StringMaker CommonSeps ForcedLogUtil HashtableUtil Resources InputStream Exception

Type ResourceUtil Extends JObject
    Field logUtil_t:LogUtil
    Field context_ResourceUtil:Object
    Field resources_ResourceUtil:Object
    Field hashMap_ResourceUtil:ABHashtable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ResourceUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.context_ResourceUtil = NullUtil_S.getInstance().NULL_OBJECT
        Self.resources_ResourceUtil = NullUtil_S.getInstance().NULL_OBJECT
        Self.hashMap_ResourceUtil = StdUtil_S.getInstance().createHashtable()
    End Method
    

    Method jinit_ResourceUtil:ResourceUtil()
        Self.jfields_ResourceUtil()
        Return Self
    End Method
    

    Method setLoadingPaths(path:String, ext:String)
        Self.logUtil_t.putF(CommonStrings_S.getInstance().NOT_IMPLEMENTED, Self, "setLoadingPaths")
    End Method
    

    Method getContext:Context()
        Return jcast_ResourceUtil_context(Self.context_ResourceUtil)
    End Method
    

    Method setContextFromActivity(activity_l:Activity)
        Self.context_ResourceUtil = activity_l
    End Method
    

    Method setContext(aContext:Context)
        Self.context_ResourceUtil = aContext
    End Method
    

    Method getResourceId:JInteger(resource:String)
        Local value:JInteger = JInteger(Self.hashMap_ResourceUtil.get(resource))
        If DebugFactory_S.getInstance() <> NoDebug__S.getInstance() Then
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(resource).append(CommonSeps_S.getInstance().COLON).append(value.toString()).toString(), Self, "getResourceId")
        End If
        Return value
    End Method
    

    Method addResource(resource:String, value:JInteger)
        If DebugFactory_S.getInstance() <> NoDebug__S.getInstance() Then
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(resource).append(CommonSeps_S.getInstance().COLON).append(value.toString()).toString(), Self, "addResource")
            If Self.containsDuplicate(resource, value) Then
                ForcedLogUtil_S.log(New StringMaker.jinit_StringMaker().append("Found Duplicate Resource: ").append(resource).toString(), Self)
            End If
        End If
        Self.hashMap_ResourceUtil.put(resource, value)
    End Method
    

    Method containsDuplicate:Int(resource:String, value:JInteger)
        Local objectArray:Object[] = HashtableUtil_S.getInstance().getKeysAsArray(Self.hashMap_ResourceUtil)
        If 1 Then
            Local index:Int = objectArray.Length
            #jl1
            While JR.preAddI(index, -1) >= 0
            Local integer_l:JInteger = JInteger(Self.hashMap_ResourceUtil.get(objectArray[index]))
            If resource <> objectArray[index] Then
                If value <> integer_l Then
                    If value.intValue() = integer_l.intValue() Then
                        Return True
                    End If
                End If
            End If
            Wend
        End If
        Return False
    End Method
    

    Method setResources(resources_l:Resources)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Resource Loader: ").append(JR.className(resources_l)).toString(), Self, "setResources")
        Self.resources_ResourceUtil = resources_l
    End Method
    

    Method getResourceAsStream:InputStream(resource:String)
        Local integer_l:JInteger = JInteger(Self.hashMap_ResourceUtil.get(resource))
        Local id:Int = integer_l.intValue()
        Local resources_l:Resources = (jcast_ResourceUtil_resources(Self.resources_ResourceUtil))
        Local inputStream_l:InputStream = resources_l.openRawResource(id)
        If inputStream_l <> Null Then
            Return inputStream_l
        End If
        Return inputStream_l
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

Function jcast_ResourceUtil_context:Context(o:Object)
    Return Context(o)
End Function

Function jcast_ResourceUtil_resources:Resources(o:Object)
    Return Resources(o)
End Function

