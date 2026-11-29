' Generated Code Do Not Modify
' package org.allbinary.data.generator
' juses UniqueIdGenerator StringMaker URLGLOBALS PATH_GLOBALS Exception

Type ProductIdGenerator Extends UniqueIdGenerator
    Field IDFILE_ProductIdGenerator:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ProductIdGenerator()
        Self.IDFILE_ProductIdGenerator = "productId"
    End Method
    

    Method jinit_ProductIdGenerator:ProductIdGenerator()
        Self.jinit_UniqueIdGenerator()
        Self.jfields_ProductIdGenerator()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getMainPath())
        stringBuffer.append(PATH_GLOBALS_S.getInstance().INIT_PATH)
        stringBuffer.append(Self.IDFILE_ProductIdGenerator)
        stringBuffer.append(UniqueIdGenerator_S.jc().EXT)
        Super.setFile(stringBuffer.toString(), Self.IDFILE_ProductIdGenerator)
        Return Self
    End Method
End Type

Type ProductIdGenerator_S
    Global jinst:ProductIdGenerator_S

    Function jc:ProductIdGenerator_S()
        If jinst = Null Then
            jinst = New ProductIdGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

