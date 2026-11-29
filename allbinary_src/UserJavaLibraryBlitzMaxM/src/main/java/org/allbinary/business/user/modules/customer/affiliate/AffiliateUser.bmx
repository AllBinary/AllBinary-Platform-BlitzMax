' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.customer.affiliate
' juses User AffiliateSales Exception HashMap WeblisketSessionInterface JBoolean

Type AffiliateUser Extends User
    Field affiliateSales_AffiliateUser_t:AffiliateSales
    

    Method jinit_AffiliateUser:AffiliateUser()
        Self.jinit_User()
        Self.affiliateSales_AffiliateUser_t = New AffiliateSales.jinit_AffiliateSales()
        Return Self
    End Method
    

    Method jinit_AffiliateUser:AffiliateUser(userHashMap:HashMap)
        Self.jinit_User(userHashMap)
        Self.affiliateSales_AffiliateUser_t = New AffiliateSales.jinit_AffiliateSales()
        Return Self
    End Method
    

    Method validateSession(weblisketSession:WeblisketSessionInterface)
        Super.validateSession(weblisketSession)
        Self.updateSession(weblisketSession)
    End Method
    

    Method updateSession(weblisketSession:WeblisketSessionInterface)
        weblisketSession.setStoreName(Self.getPermissions())
    End Method
    

    Method isSessionValid:JBoolean()
        Return Self.affiliateSales_AffiliateUser_t.isValid()
    End Method
End Type

Type AffiliateUser_S
    Global jinst:AffiliateUser_S

    Function jc:AffiliateUser_S()
        If jinst = Null Then
            jinst = New AffiliateUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

