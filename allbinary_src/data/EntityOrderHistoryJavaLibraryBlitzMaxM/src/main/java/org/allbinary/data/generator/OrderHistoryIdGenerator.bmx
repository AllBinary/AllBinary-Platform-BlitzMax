' Generated Code Do Not Modify
' package org.allbinary.data.generator
' juses UniqueIdGenerator StringMaker URLGLOBALS PATH_GLOBALS Exception

Type OrderHistoryIdGenerator Extends UniqueIdGenerator
    Field IDFILE_OrderHistoryIdGenerator:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderHistoryIdGenerator()
        Self.IDFILE_OrderHistoryIdGenerator = "orderhistoryId"
    End Method
    

    Method jinit_OrderHistoryIdGenerator:OrderHistoryIdGenerator()
        Self.jinit_UniqueIdGenerator()
        Self.jfields_OrderHistoryIdGenerator()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getMainPath())
        stringBuffer.append(PATH_GLOBALS_S.getInstance().INIT_PATH)
        stringBuffer.append(Self.IDFILE_OrderHistoryIdGenerator)
        stringBuffer.append(UniqueIdGenerator_S.jc().EXT)
        Super.setFile(stringBuffer.toString(), Self.IDFILE_OrderHistoryIdGenerator)
        Return Self
    End Method
End Type

Type OrderHistoryIdGenerator_S
    Global jinst:OrderHistoryIdGenerator_S

    Function jc:OrderHistoryIdGenerator_S()
        If jinst = Null Then
            jinst = New OrderHistoryIdGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

