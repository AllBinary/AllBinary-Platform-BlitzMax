' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request.session
' juses JInteger OrderInterface Exception UserRole

Interface WeblisketSessionInterface
    Method clear()
    Method getAttempts:JInteger()
    Method getAuthentication:String()
    Method getCreationTime:Long()
    Method getId:String()
    Method getLastAccessedTime:Long()
    Method getOrder:OrderInterface()
    Method getPassword:String()
    Method getPaymentMethod:String()
    Method getRole:UserRole()
    Method getStoreName:String()
    Method getTimeout:String()
    Method getUserName:String()
    Method getWebAppPath:String()
    Method removeBasket()
    Method setAttempts(value:JInteger)
    Method setAuthenticated()
    Method setAuthenticated(value:Int)
    Method setPassword(password:String)
    Method setPaymentMethod(value:String)
    Method setRole(aRole:UserRole)
    Method setStoreName(value:String)
    Method setTimeout(value:String)
    Method setUserName(userName:String)
End Interface

Type WeblisketSessionInterface_S
    Global jinst:WeblisketSessionInterface_S

    Function jc:WeblisketSessionInterface_S()
        If jinst = Null Then
            jinst = New WeblisketSessionInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

