{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.loader
module AbeClassLoader (module AbeClassLoader, module ClassLoader) where

import ClassLoader hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, findLoadedClass1, findLoadedClass1_super, findLoadedClass1_impl, loadClass_j1, loadClass_j1_super, loadClass_j1_impl, loadClass, loadClass_j2, loadClass_j2_super, loadClass_j2_impl, loadClass, loadClassBytesFromFile, loadClassBytesFromFile_super, loadClassBytesFromFile_impl, oldLoadClass, oldLoadClass_super, oldLoadClass_impl, logUtil, abCryptUtil, lOAD_CLASS, classes, eNCRYPTED_EXTENSION, pATH, key)
import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified Class -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified FileInputStream -- java.io.FileInputStream
import qualified IOException -- java.io.IOException
import qualified Map -- java.util.Map
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified LogBuffer -- org.allbinary.logic.communication.log.LogBuffer
import qualified LogFactory -- org.allbinary.logic.communication.log.LogFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StreamUtil -- org.allbinary.logic.io.StreamUtil
import qualified AbPathData -- org.allbinary.logic.io.path.AbPathData
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified AbCryptUtil -- org.allbinary.logic.system.security.AbCryptUtil
import qualified URLGLOBALS -- org.allbinary.globals.URLGLOBALS
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified ClassLoader

default (Int, Int64, Double)

data AbeClassLoader = AbeClassLoader
    { header_ :: JavaHeader
    , base :: ClassLoader.ClassLoader
    , logUtil :: IORef (LogUtil.LogUtil)
    , abCryptUtil :: IORef (AbCryptUtil.AbCryptUtil)
    , lOAD_CLASS :: IORef (String)
    , eNCRYPTED_EXTENSION :: IORef (String)
    , key :: IORef (String)
    }

instance JavaNull AbeClassLoader where
    javaNull = javaNullRecord "AbeClassLoader"

instance JavaEquals AbeClassLoader where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AbeClassLoader where
    (==) = jrecordEquals

instance JavaObjectClass AbeClassLoader where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.system.loader.AbeClassLoader"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ClassLoader.ClassLoader) a => JavaFieldOf.JFieldOf n AbeClassLoader a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" AbeClassLoader a where
    jfieldOf object = object.logUtil

instance (a ~ (AbCryptUtil.AbCryptUtil)) => JavaFieldOf.JFieldOf "abCryptUtil" AbeClassLoader a where
    jfieldOf object = object.abCryptUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lOAD_CLASS" AbeClassLoader a where
    jfieldOf object = object.lOAD_CLASS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eNCRYPTED_EXTENSION" AbeClassLoader a where
    jfieldOf object = object.eNCRYPTED_EXTENSION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "key" AbeClassLoader a where
    jfieldOf object = object.key

classes :: IORef (Map.Map)
{-# NOINLINE classes #-}
classes = unsafePerformIO ((fmap (\value_ -> javaCast value_ :: Map.Map) (StdUtil.createHashMap ((jio (StdUtil.getInstance))))) >>= newIORef)

pATH :: IORef (String)
{-# NOINLINE pATH #-}
pATH = unsafePerformIO (newIORef (javaNull))

newRecord_ :: IO AbeClassLoader
newRecord_ = do
    base <- ClassLoader.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    abCryptUtil <- newIORef javaNull
    lOAD_CLASS <- newIORef ""
    eNCRYPTED_EXTENSION <- newIORef ""
    key <- newIORef ""
    let this = AbeClassLoader header_ base logUtil abCryptUtil lOAD_CLASS eNCRYPTED_EXTENSION key
    jregisterLevel header_ this
    jregisterMethod header_ "findLoadedClass1" (\() -> findLoadedClass1_impl this)
    jregisterMethod header_ "loadClass" (\() -> loadClass_j1_impl this)
    jregisterMethod header_ "loadClass_2" (\() -> loadClass_j2_impl this)
    jregisterMethod header_ "loadClassBytesFromFile" (\() -> loadClassBytesFromFile_impl this)
    jregisterMethod header_ "oldLoadClass" (\() -> oldLoadClass_impl this)
    pure this

initFields_ :: AbeClassLoader -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.abCryptUtil =<< (AbCryptUtil.getInstance)
    jset this.lOAD_CLASS ("loadClass")
    jset this.eNCRYPTED_EXTENSION (((jget ((jio (AbPathData.getInstance))).eXTENSION_SEP) ++ "abc"))
    pure ()

new_2 :: ClassLoader.ClassLoader -> String -> IO AbeClassLoader
new_2 parent key = do
    this <- newRecord_
    init_2 this parent key
    pure this

init_2 :: AbeClassLoader -> ClassLoader.ClassLoader -> String -> IO ()
init_2 this parent key = do
        ClassLoader.init_1 this.base (parent)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).key (key)
        jset AbeClassLoader.pATH (((jio (URLGLOBALS.getWebappPath)) ++ "WEB-INF/classes/"))
        pure ()


findLoadedClass1 :: (JavaObjectClass this_) => this_ -> String -> IO (Class.Class)
findLoadedClass1 object_ a1 = jmethod object_ "findLoadedClass1" (\() -> (findLoadedClass1_impl (javaCast object_ :: AbeClassLoader))) () a1

findLoadedClass1_super :: (JavaObjectClass this_) => this_ -> String -> IO (Class.Class)
findLoadedClass1_super object_ a1 = (findLoadedClass1_impl (javaCast object_ :: AbeClassLoader)) a1

findLoadedClass1_impl :: AbeClassLoader -> String -> IO (Class.Class)
findLoadedClass1_impl this name = do
        jpure ((javaCast (jio (Map.get ((jget AbeClassLoader.classes)) name)) :: Class.Class))


-- throws ClassNotFoundException
loadClass_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (Class.Class)
loadClass_j1 object_ a1 = jmethod object_ "loadClass" (\() -> (loadClass_j1_impl (javaCast object_ :: AbeClassLoader))) () a1

loadClass_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (Class.Class)
loadClass_j1_super object_ a1 = (loadClass_j1_impl (javaCast object_ :: AbeClassLoader)) a1

loadClass_j1_impl :: AbeClassLoader -> String -> IO (Class.Class)
loadClass_j1_impl this name = do
        (AbeClassLoader.loadClass_j2 this name False)


-- throws ClassNotFoundException
loadClass_j2 :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Class.Class)
loadClass_j2 object_ a1 a2 = jmethod object_ "loadClass_2" (\() -> (loadClass_j2_impl (javaCast object_ :: AbeClassLoader))) () a1 a2

loadClass_j2_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Class.Class)
loadClass_j2_super object_ a1 a2 = (loadClass_j2_impl (javaCast object_ :: AbeClassLoader)) a1 a2

loadClass_j2_impl :: AbeClassLoader -> String -> Bool -> IO (Class.Class)
loadClass_j2_impl this name resolve = do
    javaCatchReturn $ do
        loadedWith <- newIORef =<< jpure ("findLoadedClass1")
        logBuffer <- (LogBuffer.new_)
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).lOADERERROR))) $ do
                Control.Monad.void (LogBuffer.logAll logBuffer)
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((("Failure loading: " ++ name) ++ "\nwith: ") ++ (jget loadedWith)) this (jget (this).lOAD_CLASS) e)
            javaReturn ((javaNull :: Class.Class))
            ) $ do
            myClass <- newIORef =<< (AbeClassLoader.findLoadedClass1 this name)
            if ((jget myClass) == javaNull) then do
                Control.Exception.handle (\(e :: JavaException) -> do
                    Control.Monad.void (LogBuffer.add logBuffer (jio (LogFactory.getInstance ((("Failed to Load Class: " ++ name) ++ "\nwith: ") ++ (jget loadedWith)) this (jget (this).lOAD_CLASS) e)))
                    ) $ do
                    jset loadedWith ("super.loadClass")
                    normalClass <- (ClassLoader.loadClass_super this.base name resolve)
                    when (normalClass /= javaNull) $ do
                        javaReturn (normalClass)
                classBytes <- (AbeClassLoader.loadClassBytesFromFile this name)
                when (classBytes == javaNull) $ do
                    javaThrow ((JavaException "ClassNotFoundException" ((("My Bytes not loaded for: " ++ name) ++ "\nwith: ") ++ "loadClassBytes")))
                assignedValue <- (ClassLoader.defineClass this name classBytes 0 (jlength classBytes))
                jset myClass (assignedValue)
                when ((jget myClass) == javaNull) $ do
                    javaThrow ((JavaException "ClassNotFoundException" ((("My Class Not Defineable for: " ++ name) ++ "\nwith: ") ++ "loadClassBytes")))
                Control.Monad.void (Map.put ((jget AbeClassLoader.classes)) name (jget myClass))
            else do
                Control.Monad.void (LogBuffer.add logBuffer (jio (LogFactory.getInstanceF ((("Already Loaded: " ++ name) ++ "\nwith: ") ++ (jget loadedWith)) this (jget (this).lOAD_CLASS))))
            Control.Monad.void (ClassLoader.resolveClass this (jget myClass))
            javaReturn ((jget myClass))

-- The Java overloads of loadClass by their parameter count
class JArity_AbeClassLoader_loadClass f_ where
    loadClass :: f_
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (Class.Class)) => JArity_AbeClassLoader_loadClass (this_ -> a1 -> IO r_) where
    loadClass = loadClass_j1
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Bool), r_ ~ (Class.Class)) => JArity_AbeClassLoader_loadClass (this_ -> a1 -> a2 -> IO r_) where
    loadClass = loadClass_j2


loadClassBytesFromFile :: (JavaObjectClass this_) => this_ -> String -> IO (JavaArray (Int8))
loadClassBytesFromFile object_ a1 = jmethod object_ "loadClassBytesFromFile" (\() -> (loadClassBytesFromFile_impl (javaCast object_ :: AbeClassLoader))) () a1

loadClassBytesFromFile_super :: (JavaObjectClass this_) => this_ -> String -> IO (JavaArray (Int8))
loadClassBytesFromFile_super object_ a1 = (loadClassBytesFromFile_impl (javaCast object_ :: AbeClassLoader)) a1

loadClassBytesFromFile_impl :: AbeClassLoader -> String -> IO (JavaArray (Int8))
loadClassBytesFromFile_impl this name = do
    javaCatchReturn $ do
        in_ <- newIORef =<< jpure (javaNull)
        cname <- newIORef =<< jpure ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).lOADERERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((("(Before LogBuffer Output) Failure loading Encrypted: " ++ name) ++ " File: ") ++ (jget cname)) "AbeClassLoader" "loadClassBytes" e)
            Control.Monad.void (StreamUtil.close ((jio (StreamUtil.getInstance))) (javaCast (jget in_)))
            ) $ do
            jset cname ((((jget AbeClassLoader.pATH) ++ (jstringReplace name '.' (jget ((jio (AbPathData.getInstance))).sEPARATORCHAR))) ++ (jget (this).eNCRYPTED_EXTENSION)))
            assignedValue <- (FileInputStream.new_1 (jget cname))
            jset in_ (assignedValue)
            decrypted <- (AbCryptUtil.decrypt ((jget (this).abCryptUtil)) (javaCast (jget in_)) (jget (this).key))
            javaReturn (decrypted)
        jpure (javaNull)


-- throws ClassNotFoundException
oldLoadClass :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Class.Class)
oldLoadClass object_ a1 a2 = jmethod object_ "oldLoadClass" (\() -> (oldLoadClass_impl (javaCast object_ :: AbeClassLoader))) () a1 a2

oldLoadClass_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Class.Class)
oldLoadClass_super object_ a1 a2 = (oldLoadClass_impl (javaCast object_ :: AbeClassLoader)) a1 a2

oldLoadClass_impl :: AbeClassLoader -> String -> Bool -> IO (Class.Class)
oldLoadClass_impl this name resolve = do
    javaCatchReturn $ do
        loadedWith <- newIORef =<< jpure ("findLoadedClass1")
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).lOADERERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ("Failure loading: " ++ name) "AbeClassLoader" (jget (this).lOAD_CLASS) e)
            javaReturn ((javaNull :: Class.Class))
            ) $ do
            myClass <- newIORef =<< (AbeClassLoader.findLoadedClass1 this name)
            if ((jget myClass) == javaNull) then do
                Control.Exception.handle (\(e :: JavaException) -> do
                    when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).lOADER))) $ do
                        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((("Failed Loaded Class: " ++ name) ++ " with: ") ++ (jget loadedWith)) this (jget (this).lOAD_CLASS))
                    ) $ do
                    jset loadedWith ("super.loadClass")
                    normalClass <- (ClassLoader.loadClass_super this.base name resolve)
                    when (normalClass /= javaNull) $ do
                        javaReturn (normalClass)
                jset loadedWith ("loadClassBytes")
                classBytes <- (AbeClassLoader.loadClassBytesFromFile this name)
                when (classBytes == javaNull) $ do
                    javaThrow ((JavaException "ClassNotFoundException" ("Bytes not loaded for: " ++ name)))
                assignedValue <- (ClassLoader.defineClass this name classBytes 0 (jlength classBytes))
                jset myClass (assignedValue)
                when ((jget myClass) == javaNull) $ do
                    javaThrow ((JavaException "ClassNotFoundException" ("Class Not Defineable for: " ++ name)))
                Control.Monad.void (Map.put ((jget AbeClassLoader.classes)) name (jget myClass))
            else do
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).lOADER))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((("Already Loaded: " ++ name) ++ " with: ") ++ (jget loadedWith)) this (jget (this).lOAD_CLASS))
            Control.Monad.void (ClassLoader.resolveClass this (jget myClass))
            javaReturn ((jget myClass))


