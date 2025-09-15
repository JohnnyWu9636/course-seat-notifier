export default function Home() {
  return (
    <main className="p-8">
      <h1 className="text-2xl font-bold">Course Seat Notifier</h1>
      <p className="mt-2 text-gray-600">
        Frontend is up. Backend health check is at <code>http://localhost:8000/healthz</code>.
      </p>
    </main>
  );
}
