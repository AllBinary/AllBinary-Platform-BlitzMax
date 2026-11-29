' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses Init LogUtil SmallIntegerSingletonFactory

Type KeyFactoryInitializer Extends Init
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_KeyFactoryInitializer()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_KeyFactoryInitializer:KeyFactoryInitializer()
        Self.jinit_Init()
        Self.jfields_KeyFactoryInitializer()
        Return Self
    End Method
    

    Method init()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.INIT)
        SmallIntegerSingletonFactory_S.getInstance().initWithRange($2D0, 6)
    End Method
End Type

Type KeyFactoryInitializer_S
    Global jinst:KeyFactoryInitializer_S

    Function jc:KeyFactoryInitializer_S()
        If jinst = Null Then
            jinst = New KeyFactoryInitializer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

