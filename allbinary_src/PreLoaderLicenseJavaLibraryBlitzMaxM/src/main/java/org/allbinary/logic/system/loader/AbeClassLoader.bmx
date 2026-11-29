' Generated Code Do Not Modify
' package org.allbinary.logic.system.loader
' juses ClassLoader LogUtil AbCryptUtil StdUtil Map AbPathData URLGLOBALS ClassNotFoundException LogBuffer LogFactory Exception NoClassDefFoundError LogConfigTypes LogConfigTypeFactory FileInputStream StringUtil StreamUtil IOException

Type AbeClassLoader Extends ClassLoader
    Field logUtil_t:LogUtil
    Field abCryptUtil_AbeClassLoader_t:AbCryptUtil
    Field LOAD_CLASS_AbeClassLoader:String
    Field ENCRYPTED_EXTENSION_AbeClassLoader:String
    Field key_AbeClassLoader:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbeClassLoader()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.abCryptUtil_AbeClassLoader_t = AbCryptUtil_S.getInstance()
        Self.LOAD_CLASS_AbeClassLoader = "loadClass"
        Self.ENCRYPTED_EXTENSION_AbeClassLoader = AbPathData_S.getInstance().EXTENSION_SEP + "abc"
    End Method
    

    Method jinit_AbeClassLoader:AbeClassLoader(parent:ClassLoader, key:String)
        Self.jinit_ClassLoader(parent)
        Self.jfields_AbeClassLoader()
        Self.key_AbeClassLoader = key
        AbeClassLoader_S.jc().PATH = URLGLOBALS_S.getWebappPath() + "WEB-INF/classes/"
        Return Self
    End Method
    

    Method findLoadedClass1:String(name:String)
        Return String(AbeClassLoader_S.jc().classes.get(name))
    End Method
    

    Method loadClass:String(name:String)
        Return Self.loadClass(name, False)
    End Method
    

    Method loadClass:String(name:String, resolve:Int)
        Local loadedWith:String = "findLoadedClass1"
        Local logBuffer_l:LogBuffer = New LogBuffer.jinit_LogBuffer()
        Try
            Local myClass:String = Self.findLoadedClass1(name)
            If myClass = Null Then
                Try
                    loadedWith = "super.loadClass"
                    Local normalClass:String = Super.loadClass(name, resolve)
                    If normalClass <> Null Then
                        Return normalClass
                    End If
                Catch e:ClassNotFoundException
                    logBuffer_l.add(LogFactory_S.getInstance((("Failed to Load Class: " + name) + "~nwith: ") + loadedWith, Self, Self.LOAD_CLASS_AbeClassLoader, e))
                Catch e:Exception
                    logBuffer_l.add(LogFactory_S.getInstance((("Failed to Load Class: " + name) + "~nwith: ") + loadedWith, Self, Self.LOAD_CLASS_AbeClassLoader, e))
                Catch e:NoClassDefFoundError
                    logBuffer_l.add(LogFactory_S.getInstanceF((("NoClassDefFoundError Failed Loaded Class: " + name) + "~nwith: ") + loadedWith, Self, Self.LOAD_CLASS_AbeClassLoader))
                End Try
                Local classBytes:Int[] = Self.loadClassBytesFromFile(name)
                If classBytes = Null Then
                    Throw New ClassNotFoundException.jinit_ClassNotFoundException((("My Bytes not loaded for: " + name) + "~nwith: ") + "loadClassBytes")
                End If
                myClass = Self.defineClass(name, classBytes, 0, classBytes.Length)
                If myClass = Null Then
                    Throw New ClassNotFoundException.jinit_ClassNotFoundException((("My Class Not Defineable for: " + name) + "~nwith: ") + "loadClassBytes")
                End If
                AbeClassLoader_S.jc().classes.put(name, myClass)
            Else
                logBuffer_l.add(LogFactory_S.getInstanceF((("Already Loaded: " + name) + "~nwith: ") + loadedWith, Self, Self.LOAD_CLASS_AbeClassLoader))
            End If
            Self.resolveClass(myClass)
            Return myClass
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LOADERERROR) Then
                logBuffer_l.logAll()
                Self.logUtil_t.put((("Failure loading: " + name) + "~nwith: ") + loadedWith, Self, Self.LOAD_CLASS_AbeClassLoader, e)
            End If
            Return Null
        End Try
        Return ""
    End Method
    

    Method loadClassBytesFromFile:Int[](name:String)
        Local in:FileInputStream = Null
        Local cname:String = StringUtil_S.getInstance().EMPTY_STRING
        Try
            cname = (AbeClassLoader_S.jc().PATH + (name).Replace(Chr(Asc(".")), Chr(AbPathData_S.getInstance().SEPARATORCHAR))) + Self.ENCRYPTED_EXTENSION_AbeClassLoader
            in = New FileInputStream.jinit_FileInputStream(cname)
            Local decrypted:Int[] = Self.abCryptUtil_AbeClassLoader_t.decrypt(in, Self.key_AbeClassLoader)
            Return decrypted
        Catch e:IOException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LOADERERROR) Then
                Self.logUtil_t.put((("(Before LogBuffer Output) Failure loading Encrypted: " + name) + " File: ") + cname, "AbeClassLoader", "loadClassBytes", e)
            End If
            StreamUtil_S.getInstance().close(in)
        Catch e:Exception
            Local loadedWith:String = "loadClassBytes"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LOADERERROR) Then
                Self.logUtil_t.put((((("(Before LogBuffer Output) Failed to Loaded Class: " + name) + " File: ") + cname) + "~nwith: ") + loadedWith, Self, "loadClassBytes", e)
            End If
        Catch e:NoClassDefFoundError
            Local loadedWith:String = "loadClassBytes"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LOADERERROR) Then
                Self.logUtil_t.putF((((("(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: " + name) + " File: ") + cname) + "~nwith: ") + loadedWith, Self, "loadClassBytes")
            End If
        End Try
        Return Null
    End Method
    

    Method oldLoadClass:String(name:String, resolve:Int)
        Local loadedWith:String = "findLoadedClass1"
        Try
            Local myClass:String = Self.findLoadedClass1(name)
            If myClass = Null Then
                Try
                    loadedWith = "super.loadClass"
                    Local normalClass:String = Super.loadClass(name, resolve)
                    If normalClass <> Null Then
                        Return normalClass
                    End If
                Catch e:ClassNotFoundException
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LOADER) Then
                        Self.logUtil_t.putF((("Failed Loaded Class: " + name) + " with: ") + loadedWith, Self, Self.LOAD_CLASS_AbeClassLoader)
                    End If
                Catch e:Exception
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LOADER) Then
                        Self.logUtil_t.putF((("Failed Loaded Class: " + name) + " with: ") + loadedWith, Self, Self.LOAD_CLASS_AbeClassLoader)
                    End If
                Catch e:NoClassDefFoundError
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LOADER) Then
                        Self.logUtil_t.putF((("Failed Loaded Class: " + name) + " with: ") + loadedWith, Self, Self.LOAD_CLASS_AbeClassLoader)
                    End If
                End Try
                loadedWith = "loadClassBytes"
                Local classBytes:Int[] = Self.loadClassBytesFromFile(name)
                If classBytes = Null Then
                    Throw New ClassNotFoundException.jinit_ClassNotFoundException("Bytes not loaded for: " + name)
                End If
                myClass = Self.defineClass(name, classBytes, 0, classBytes.Length)
                If myClass = Null Then
                    Throw New ClassNotFoundException.jinit_ClassNotFoundException("Class Not Defineable for: " + name)
                End If
                AbeClassLoader_S.jc().classes.put(name, myClass)
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LOADER) Then
                    Self.logUtil_t.putF((("Already Loaded: " + name) + " with: ") + loadedWith, Self, Self.LOAD_CLASS_AbeClassLoader)
                End If
            End If
            Self.resolveClass(myClass)
            Return myClass
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LOADERERROR) Then
                Self.logUtil_t.put("Failure loading: " + name, "AbeClassLoader", Self.LOAD_CLASS_AbeClassLoader, e)
            End If
            Return Null
        End Try
        Return ""
    End Method
End Type

Type AbeClassLoader_S
    Global jinst:AbeClassLoader_S
    Field classes:Map
    Field PATH:String

    Function jc:AbeClassLoader_S()
        If jinst = Null Then
            jinst = New AbeClassLoader_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.classes = StdUtil_S.getInstance().createHashMap()
    End Method
End Type

