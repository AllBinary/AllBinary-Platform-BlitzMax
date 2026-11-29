' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses

Type URIResolverStrings Extends JObject
    Field IMPORT_URL:String
    Field ATTEMPT:String
    Field BASE:String
    Field NEW_PATH:String
    Field NOTE:String
    Field URL_GLOBAL:String
    Field REQUIRED_EXTENSION:String
    Field RESOLVE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_URIResolverStrings()
        Self.IMPORT_URL = "/{import url}"
        Self.ATTEMPT = "attempt to use xsl:import: href="
        Self.BASE = "~nBase= "
        Self.NEW_PATH = "~nNew path= "
        Self.NOTE = "~nNote: "
        Self.URL_GLOBAL = " is a urlglobal"
        Self.REQUIRED_EXTENSION = "~nRequired Extension: "
        Self.RESOLVE = "resolve"
    End Method

    Method jinit_URIResolverStrings:URIResolverStrings()
        Self.jfields_URIResolverStrings()
        Return Self
    End Method
End Type

Type URIResolverStrings_S
    Global jinst:URIResolverStrings_S
    Field instance:URIResolverStrings

    Function jc:URIResolverStrings_S()
        If jinst = Null Then
            jinst = New URIResolverStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New URIResolverStrings.jinit_URIResolverStrings()
    End Method
    

    Function getInstance:URIResolverStrings()
        Return URIResolverStrings_S.jc().instance
    End Function
End Type

