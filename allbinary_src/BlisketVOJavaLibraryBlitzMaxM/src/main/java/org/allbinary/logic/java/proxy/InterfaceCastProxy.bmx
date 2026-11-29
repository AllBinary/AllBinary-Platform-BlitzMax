' Generated Code Do Not Modify
' package org.allbinary.logic.java.proxy
' juses InvocationHandler Proxy Method_ Throwable

Type InterfaceCastProxy Extends JObject Implements InvocationHandler
    Field anyType_InterfaceCastProxy:Object
    

    Method jinit_InterfaceCastProxy:InterfaceCastProxy(anyType:Object)
        Self.anyType_InterfaceCastProxy = anyType
        Return Self
    End Method
    

    Method invoke:Object(proxyObject:Object, proxyMethod:Method_, proxyArgs:Object[])
        Local methodName:String = proxyMethod.getName()
        Local realMethod:Method_ = JR.className(Self.anyType_InterfaceCastProxy).getMethod(methodName, proxyMethod.getParameterTypes())
        If (Not realMethod.isAccessible()) Then
            realMethod.setAccessible(True)
        End If
        Return proxyMethod.invoke(Self.anyType_InterfaceCastProxy, proxyArgs)
    End Method
End Type

Type InterfaceCastProxy_S
    Global jinst:InterfaceCastProxy_S

    Function jc:InterfaceCastProxy_S()
        If jinst = Null Then
            jinst = New InterfaceCastProxy_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function newInstance:Object(anyType:Object)
        Return Proxy_S.newProxyInstance(JR.className(anyType).getClassLoader(), JR.className(anyType).getInterfaces(), New InterfaceCastProxy.jinit_InterfaceCastProxy(anyType))
    End Function
End Type

