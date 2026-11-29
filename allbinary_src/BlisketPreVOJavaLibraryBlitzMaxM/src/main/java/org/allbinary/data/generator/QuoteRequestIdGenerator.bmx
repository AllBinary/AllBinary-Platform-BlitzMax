' Generated Code Do Not Modify
' package org.allbinary.data.generator
' juses UniqueIdGenerator StringMaker URLGLOBALS PATH_GLOBALS Exception

Type QuoteRequestIdGenerator Extends UniqueIdGenerator
    Field IDFILE_QuoteRequestIdGenerator:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_QuoteRequestIdGenerator()
        Self.IDFILE_QuoteRequestIdGenerator = "quoterequestId"
    End Method
    

    Method jinit_QuoteRequestIdGenerator:QuoteRequestIdGenerator()
        Self.jinit_UniqueIdGenerator()
        Self.jfields_QuoteRequestIdGenerator()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getMainPath())
        stringBuffer.append(PATH_GLOBALS_S.getInstance().INIT_PATH)
        stringBuffer.append(Self.IDFILE_QuoteRequestIdGenerator)
        stringBuffer.append(UniqueIdGenerator_S.jc().EXT)
        Super.setFile(stringBuffer.toString(), Self.IDFILE_QuoteRequestIdGenerator)
        Return Self
    End Method
End Type

Type QuoteRequestIdGenerator_S
    Global jinst:QuoteRequestIdGenerator_S

    Function jc:QuoteRequestIdGenerator_S()
        If jinst = Null Then
            jinst = New QuoteRequestIdGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

