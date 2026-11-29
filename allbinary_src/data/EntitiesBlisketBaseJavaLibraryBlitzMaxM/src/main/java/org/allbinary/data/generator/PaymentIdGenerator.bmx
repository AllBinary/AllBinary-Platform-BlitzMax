' Generated Code Do Not Modify
' package org.allbinary.data.generator
' juses UniqueIdGenerator StringMaker URLGLOBALS PATH_GLOBALS Exception

Type PaymentIdGenerator Extends UniqueIdGenerator
    Field IDFILE_PaymentIdGenerator:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentIdGenerator()
        Self.IDFILE_PaymentIdGenerator = "paymentId"
    End Method
    

    Method jinit_PaymentIdGenerator:PaymentIdGenerator()
        Self.jinit_UniqueIdGenerator()
        Self.jfields_PaymentIdGenerator()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getMainPath())
        stringBuffer.append(PATH_GLOBALS_S.getInstance().INIT_PATH)
        stringBuffer.append(Self.IDFILE_PaymentIdGenerator)
        stringBuffer.append(UniqueIdGenerator_S.jc().EXT)
        Super.setFile(stringBuffer.toString(), Self.IDFILE_PaymentIdGenerator)
        Return Self
    End Method
End Type

Type PaymentIdGenerator_S
    Global jinst:PaymentIdGenerator_S

    Function jc:PaymentIdGenerator_S()
        If jinst = Null Then
            jinst = New PaymentIdGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

