' Generated Code Do Not Modify
' package org.allbinary.data.generator
' juses UniqueIdGenerator StringMaker URLGLOBALS PATH_GLOBALS Exception

Type OrderIdGenerator Extends UniqueIdGenerator
    Field IDFILE_OrderIdGenerator:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderIdGenerator()
        Self.IDFILE_OrderIdGenerator = "orderId"
    End Method
    

    Method jinit_OrderIdGenerator:OrderIdGenerator()
        Self.jinit_UniqueIdGenerator()
        Self.jfields_OrderIdGenerator()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getMainPath())
        stringBuffer.append(PATH_GLOBALS_S.getInstance().INIT_PATH)
        stringBuffer.append(Self.IDFILE_OrderIdGenerator)
        stringBuffer.append(UniqueIdGenerator_S.jc().EXT)
        Super.setFile(stringBuffer.toString(), Self.IDFILE_OrderIdGenerator)
        Return Self
    End Method
End Type

Type OrderIdGenerator_S
    Global jinst:OrderIdGenerator_S

    Function jc:OrderIdGenerator_S()
        If jinst = Null Then
            jinst = New OrderIdGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

