' Generated Code Do Not Modify
' package org.allbinary.data.generator
' juses UniqueIdGenerator StringMaker URLGLOBALS PATH_GLOBALS Exception

Type OrderItemIdGenerator Extends UniqueIdGenerator
    Field IDFILE_OrderItemIdGenerator:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderItemIdGenerator()
        Self.IDFILE_OrderItemIdGenerator = "orderitemId.unq"
    End Method
    

    Method jinit_OrderItemIdGenerator:OrderItemIdGenerator()
        Self.jinit_UniqueIdGenerator()
        Self.jfields_OrderItemIdGenerator()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getMainPath())
        stringBuffer.append(PATH_GLOBALS_S.getInstance().INIT_PATH)
        stringBuffer.append(Self.IDFILE_OrderItemIdGenerator)
        stringBuffer.append(UniqueIdGenerator_S.jc().EXT)
        Super.setFile(stringBuffer.toString(), Self.IDFILE_OrderItemIdGenerator)
        Return Self
    End Method
End Type

Type OrderItemIdGenerator_S
    Global jinst:OrderItemIdGenerator_S

    Function jc:OrderItemIdGenerator_S()
        If jinst = Null Then
            jinst = New OrderItemIdGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

