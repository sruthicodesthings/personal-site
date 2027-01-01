import type { Metadata } from "next";
import "./globals.css";
export const metadata: Metadata = {title:"personal site",description:"Books, music, films and everything else."};
export default function RootLayout({children}:{children:React.ReactNode}){return <html lang="en"><body>{children}</body></html>}