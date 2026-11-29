' Generated Code Do Not Modify
' package org.allbinary.data.generator
' juses UniqueIdGenerator StringMaker URLGLOBALS PATH_GLOBALS Exception

Type PaymentGatewayIdGenerator Extends UniqueIdGenerator
    Field IDFILE_PaymentGatewayIdGenerator:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentGatewayIdGenerator()
        Self.IDFILE_PaymentGatewayIdGenerator = "paymentgatewayId"
    End Method
    

    Method jinit_PaymentGatewayIdGenerator:PaymentGatewayIdGenerator()
        Self.jinit_UniqueIdGenerator()
        Self.jfields_PaymentGatewayIdGenerator()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getMainPath())
        stringBuffer.append(PATH_GLOBALS_S.getInstance().INIT_PATH)
        stringBuffer.append(Self.IDFILE_PaymentGatewayIdGenerator)
        stringBuffer.append(UniqueIdGenerator_S.jc().EXT)
        Super.setFile(stringBuffer.toString(), Self.IDFILE_PaymentGatewayIdGenerator)
        Return Self
    End Method
End Type

Type PaymentGatewayIdGenerator_S
    Global jinst:PaymentGatewayIdGenerator_S

    Function jc:PaymentGatewayIdGenerator_S()
        If jinst = Null Then
            jinst = New PaymentGatewayIdGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

