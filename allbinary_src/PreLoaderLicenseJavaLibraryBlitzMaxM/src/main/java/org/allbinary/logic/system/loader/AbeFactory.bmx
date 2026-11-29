' Generated Code Do Not Modify
' package org.allbinary.logic.system.loader
' juses LogUtil LogConfigTypes LogConfigTypeFactory LicensingException Exception AbeClientInformationInterface Constructor WebappClassLoaderInfo ClassLoader AbeClassLoader AbKeys StringMaker CommonSeps ConstructorUtil

Type AbeFactory Extends JObject
    Field logUtil_t:LogUtil
    Field useCustomLoader_AbeFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbeFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.useCustomLoader_AbeFactory = False
    End Method
    

    Method jinit_AbeFactory:AbeFactory()
        Self.jfields_AbeFactory()
        Return Self
    End Method
    

    Method getInstance:Object(abeClientInformation:AbeClientInformationInterface, className:String)
        Try
            Return Self.getClass(abeClientInformation, className).newInstance()
        Catch e:LicensingException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LOADERERROR) Then
                Self.logUtil_t.put("Failure for: " + className, Self, "getInstance(classname)", e)
            End If
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LOADERERROR) Then
                Self.logUtil_t.put("Failure for: " + className, Self, "getInstance(classname)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getInstance:Object(abeClientInformation:AbeClientInformationInterface, className:String, classes:String[], params:Object[])
        Local constructor_l:Constructor = Null
        Try
            Local parent:ClassLoader = WebappClassLoaderInfo_S.getLoader()
            If Self.useCustomLoader_AbeFactory Then
                Local loader:ClassLoader = New AbeClassLoader.jinit_AbeClassLoader(parent, AbKeys_S.getInstance().getKey(abeClientInformation, className))
                Local myClass:String = loader.loadClass(className)
                constructor_l = myClass.getConstructor(classes)
                Return constructor_l.newInstance(params)
            Else
                Local myClass:String = parent.loadClass(className)
                constructor_l = myClass.getConstructor(classes)
                Return constructor_l.newInstance(params)
            End If
        Catch e:LicensingException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LOADERERROR) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Failure for: ")
                stringBuffer.append(className)
                stringBuffer.append(CommonSeps_S.getInstance().SPACE)
                stringBuffer.append(ConstructorUtil_S.view(constructor_l, CommonSeps_S.getInstance().NEW_LINE))
                Self.logUtil_t.put(stringBuffer.toString(), Self, "getInstance(className,params)", e)
            End If
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LOADERERROR) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Failure for: ")
                stringBuffer.append(className)
                stringBuffer.append(CommonSeps_S.getInstance().SPACE)
                stringBuffer.append(ConstructorUtil_S.view(constructor_l, CommonSeps_S.getInstance().NEW_LINE))
                Self.logUtil_t.put(stringBuffer.toString(), Self, "getInstance(className,params)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getClass:String(abeClientInformation:AbeClientInformationInterface, className:String)
        Try
            Local parent:ClassLoader = WebappClassLoaderInfo_S.getLoader()
            If Self.useCustomLoader_AbeFactory Then
                Local loader:ClassLoader = New AbeClassLoader.jinit_AbeClassLoader(parent, AbKeys_S.getInstance().getKey(abeClientInformation, className))
                Local c:String = loader.loadClass(className)
                Return c
            Else
                Local c:String = parent.loadClass(className)
                Return c
            End If
        Catch e:LicensingException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LOADERERROR) Then
                Self.logUtil_t.put("Failure for: " + className, Self, "getClass(className)", e)
            End If
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LOADERERROR) Then
                Self.logUtil_t.put("Failure for: " + className, Self, "getClass(className)", e)
            End If
            Return Null
        End Try
        Return ""
    End Method
End Type

Type AbeFactory_S
    Global jinst:AbeFactory_S
    Field instance:AbeFactory

    Function jc:AbeFactory_S()
        If jinst = Null Then
            jinst = New AbeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AbeFactory.jinit_AbeFactory()
    End Method
    

    Function getInstance:AbeFactory()
        Return AbeFactory_S.jc().instance
    End Function
End Type

