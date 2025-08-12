import requests
import time
import os
import sys

def cleanup_discontinued_products():
    """Delete all discontinued products via the API"""
    
    backend_url = os.environ.get('BACKEND_URL', 'http://backend-service:5000')
    api_url = f"{backend_url}/api/products"
    
    print(f"Starting cleanup job at {time.strftime('%Y-%m-%d %H:%M:%S')}")
    print(f"Backend URL: {backend_url}")
    
    try:
        # Get all products
        print("Fetching all products...")
        response = requests.get(api_url, timeout=30)
        response.raise_for_status()
        products = response.json()
        
        print(f"Found {len(products)} total products")
        
        # Find discontinued products
        discontinued_products = [p for p in products if p.get('discontinued', False)]
        print(f"Found {len(discontinued_products)} discontinued products")
        
        if not discontinued_products:
            print("No discontinued products to clean up.")
            return
        
        # Delete each discontinued product
        deleted_count = 0
        for product in discontinued_products:
            try:
                product_id = product['id']
                product_name = product['name']
                
                print(f"Deleting product ID {product_id}: {product_name}")
                delete_response = requests.delete(f"{api_url}/{product_id}", timeout=30)
                delete_response.raise_for_status()
                
                deleted_count += 1
                print(f"Successfully deleted: {product_name}")
                
            except Exception as e:
                print(f"Failed to delete product {product.get('name', 'Unknown')}: {e}")
        
        print(f"Cleanup completed! Deleted {deleted_count} discontinued products.")
        
    except Exception as e:
        print(f"Cleanup job failed: {e}")
        sys.exit(1)

if __name__ == "__main__":
    cleanup_discontinued_products()